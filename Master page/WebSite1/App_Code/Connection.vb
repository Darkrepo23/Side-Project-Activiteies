
Imports System.Configuration
Imports System.Data
Imports System.Data.Sql
Imports System.Data.SqlClient

Public Class Connection

    ' ------------------------------------------------------------------
    ' PORTABLE CONNECTION STRING
    ' ------------------------------------------------------------------
    ' The connection is resolved once per application start:
    '   1. If web.config has <add name="PersonalInfoDb" ... />, that wins.
    '   2. Otherwise common local SQL Server / LocalDB instances are tried.
    '   3. Finally SQL Server Browser is asked for named instances.
    ' This means the same project runs on any laptop without editing code.

    Private Shared _resolvedConnectionString As String = Nothing
    Private Shared ReadOnly _resolveLock As New Object()

    ' Database server name this application ended up using (for diagnostics).
    Public Shared ReadOnly Property ResolvedDataSource As String
        Get
            Dim builder As New SqlConnectionStringBuilder(ConnectionStringValue)
            Return builder.DataSource
        End Get
    End Property

    ' Database Connection String (resolved for the current machine)
    Public ReadOnly Property ConnectionString As String
        Get
            Return ConnectionStringValue()
        End Get
    End Property

    Private Shared ReadOnly Property ConnectionStringValue As String
        Get
            If _resolvedConnectionString Is Nothing Then

                SyncLock _resolveLock

                    If _resolvedConnectionString Is Nothing Then
                        _resolvedConnectionString = FindConnectionString()
                    End If

                End SyncLock

            End If

            Return _resolvedConnectionString
        End Get
    End Property

    ' Main SQL Connection
    Public Connect As SqlConnection

    ' Array/List of SQL Parameters
    Public Parameters As New List(Of SqlParameter)

    ' Stores the result of every query
    Public Data As DataSet

    ' Counts the query results
    Public DataCount As Integer

    ' Message of the last database error (empty when the last query succeeded)
    Public LastError As String = ""

    Public Sub New()
        Connect = New SqlConnection(ConnectionStringValue)
    End Sub


    Private Shared Function FindConnectionString() As String

        ' 1) Explicit setting from web.config.
        Dim configured As ConnectionStringSettings = ConfigurationManager.ConnectionStrings("PersonalInfoDb")

        If configured IsNot Nothing AndAlso Not String.IsNullOrEmpty(configured.ConnectionString.Trim()) Then
            Return configured.ConnectionString
        End If

        ' 2) / 3) Auto-detect the server that actually has the database.
        Dim fallbackDataSource As String = ""

        For Each dataSource As String In GetCandidateDataSources()

            Select Case CheckServer(dataSource)

                Case 2 ' server reachable AND asp_website exists
                    Return BuildConnectionString(dataSource)

                Case 1 ' server reachable but database missing
                    If fallbackDataSource = "" Then
                        fallbackDataSource = dataSource
                    End If

            End Select

        Next

        ' A reachable server without the database is still better than nothing:
        ' the page will show a clear database error until script.sql is run.
        If fallbackDataSource <> "" Then
            Return BuildConnectionString(fallbackDataSource)
        End If

        ' Nothing answered: keep the app alive so the page can show a
        ' friendly message instead of crashing.
        Return BuildConnectionString(".\SQLEXPRESS")

    End Function


    Private Shared Function GetCandidateDataSources() As List(Of String)

        Dim candidates As New List(Of String)()

        ' The current computer's default SQL Express instance is usually
        ' the fastest match, so try it first.
        candidates.Add(Environment.MachineName & "\SQLEXPRESS")
        candidates.Add(".\SQLEXPRESS")
        candidates.Add("(local)\SQLEXPRESS")
        candidates.Add("localhost\SQLEXPRESS")
        candidates.Add("(LocalDB)\v11.0")
        candidates.Add("(LocalDB)\MSSQLLocalDB")
        candidates.Add(".\SQLExpress")
        candidates.Add(".")
        candidates.Add("(local)")
        candidates.Add("localhost")

        ' Add any other named instance the SQL Browser service can see.
        Try

            Dim sources As DataTable = SqlDataSourceEnumerator.Instance.GetDataSources()

            For Each row As DataRow In sources.Rows

                Dim serverName As String = Convert.ToString(row("ServerName")).Trim()
                Dim instanceName As String = Convert.ToString(row("InstanceName")).Trim()

                If serverName = "" Then
                    Continue For
                End If

                If instanceName <> "" Then
                    serverName &= "\" & instanceName
                End If

                If Not candidates.Contains(serverName) Then
                    candidates.Add(serverName)
                End If

            Next

        Catch
            ' SQL Browser is often disabled; not finding extra names is fine.
        End Try

        Return candidates

    End Function


    ' 0 = server is not reachable
    ' 1 = server is reachable but asp_website does not exist yet
    ' 2 = server is reachable and asp_website exists
    Private Shared Function CheckServer(ByVal dataSource As String) As Integer

        Try

            Dim builder As New SqlConnectionStringBuilder()
            builder.DataSource = dataSource
            builder.InitialCatalog = "master"
            builder.IntegratedSecurity = True
            builder.ConnectTimeout = 3

            Using test As New SqlConnection(builder.ConnectionString)

                test.Open()

                Using checker As New SqlCommand("SELECT DB_ID(N'asp_website')", test)

                    Dim result As Object = checker.ExecuteScalar()

                    If result Is Nothing OrElse Convert.IsDBNull(result) Then
                        Return 1
                    End If

                    Return 2

                End Using

            End Using

        Catch
            Return 0
        End Try

    End Function


    Private Shared Function BuildConnectionString(ByVal dataSource As String) As String

        Dim builder As New SqlConnectionStringBuilder()
        builder.DataSource = dataSource
        builder.InitialCatalog = "asp_website"
        builder.IntegratedSecurity = True
        builder.ConnectTimeout = 5

        Return builder.ConnectionString

    End Function


    ' Open Database Connection
    Public Sub Open()

        If Connect.State = ConnectionState.Closed Then
            Connect.Open()
        End If

    End Sub


    ' Close Database Connection
    Public Sub Close()

        If Connect.State = ConnectionState.Open Then
            Connect.Close()
        End If

    End Sub


    ' Add SQL Parameters
    Public Sub AddParam(ByVal key As String, ByVal value As Object)

        If value Is Nothing Then
            value = DBNull.Value
        End If

        Parameters.Add(New SqlParameter(key, value))

    End Sub


    ' Execute SQL Query
    Public Function Query(ByVal command_query As String) As Boolean

        LastError = ""

        Try

            Open()

            Using command As New SqlCommand(command_query, Connect)

                ' Add Parameters to Command
                If Parameters.Count > 0 Then

                    For Each param As SqlParameter In Parameters
                        command.Parameters.Add(param)
                    Next

                    Parameters.Clear()

                End If


                ' INSERT, UPDATE, DELETE
                If command_query.TrimStart().StartsWith("INSERT", StringComparison.OrdinalIgnoreCase) OrElse
                   command_query.TrimStart().StartsWith("UPDATE", StringComparison.OrdinalIgnoreCase) OrElse
                   command_query.TrimStart().StartsWith("DELETE", StringComparison.OrdinalIgnoreCase) Then

                    Dim rowsAffected As Integer = command.ExecuteNonQuery()

                    Return rowsAffected > 0


                    ' SELECT
                ElseIf command_query.TrimStart().StartsWith("SELECT", StringComparison.OrdinalIgnoreCase) Then

                    Using adapter As New SqlDataAdapter(command)

                        Data = New DataSet()

                        DataCount = adapter.Fill(Data)

                    End Using

                    Return DataCount > 0

                Else

                    Return False

                End If

            End Using

        Catch ex As Exception

            ' Fallback: keep the page alive and let the caller show a message
            ' instead of throwing an unhandled data type / SQL error.
            LastError = ex.Message
            Return False

        Finally

            ' Never leave parameters behind for the next query.
            Parameters.Clear()
            Close()

        End Try

    End Function

End Class
