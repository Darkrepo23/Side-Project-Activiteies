
Imports System.Data
Imports System.Globalization
Imports System.Text.RegularExpressions

Partial Class _Default
    Inherits System.Web.UI.Page

    ' Create Database Connection
    Dim CONNECT As New Connection()

    ' ID of the record currently loaded for editing (0 = insert mode)
    Private Property EditID As Integer
        Get
            Dim id As Integer = 0

            If ViewState("EditID") IsNot Nothing Then
                Integer.TryParse(Convert.ToString(ViewState("EditID")), id)
            End If

            Return id
        End Get
        Set(ByVal value As Integer)
            ViewState("EditID") = value
        End Set
    End Property

    Private ReadOnly Property IsEditing As Boolean
        Get
            Return EditID > 0
        End Get
    End Property


    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        ' Use the browser's native date picker and block impossible dates.
        txtBirthDate.Attributes("type") = "date"
        txtBirthDate.Attributes("min") = "1900-01-01"
        txtBirthDate.Attributes("max") = DateTime.Today.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)

        UpdateFormMode()

        If Not IsPostBack Then
            LoadRecords()
        End If

    End Sub


    Protected Sub btnSubmit_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnSubmit.Click

        If IsEditing Then
            UpdateRecord()
        Else
            Register()
        End If

    End Sub


    Protected Sub btnClear_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnClear.Click

        ResetForm()

    End Sub


    Protected Sub btnCancelEdit_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnCancelEdit.Click

        ResetForm()

    End Sub


    Private Sub ShowAlert(ByVal message As String)

        Dim safeMessage As String =
            System.Web.HttpUtility.JavaScriptStringEncode(message)

        ClientScript.RegisterStartupScript(
            Me.GetType(),
            "validationAlert",
            "alert('" & safeMessage & "');",
            True)

    End Sub


    ' ==========================================
    ' FORM MODE / RESET
    ' ==========================================
    Private Sub UpdateFormMode()

        If IsEditing Then

            btnSubmit.Text = "Update Information"
            btnCancelEdit.Visible = True
            lblFormMode.Text = "Editing record #" & EditID.ToString(CultureInfo.InvariantCulture)
            lblFormMode.Visible = True

        Else

            btnSubmit.Text = "Save Information"
            btnCancelEdit.Visible = False
            lblFormMode.Text = ""
            lblFormMode.Visible = False

        End If

    End Sub


    Private Sub ResetForm()

        EditID = 0
        ClearForm()
        UpdateFormMode()

    End Sub


    Private Sub ClearForm()

        txtFirstName.Text = ""
        txtMiddleName.Text = ""
        txtLastName.Text = ""
        txtDisplayName.Text = ""
        txtBirthDate.Text = ""
        txtNationality.Text = ""
        txtPlaceOfBirth.Text = ""
        txtEmail.Text = ""
        txtContact.Text = ""
        txtAddress.Text = ""
        txtEmergencyName.Text = ""
        txtEmergencyContact.Text = ""

        rblGender.ClearSelection()
        ddlCivilStatus.SelectedIndex = 0

    End Sub


    ' ==========================================
    ' INSERT RECORD
    ' ==========================================
    Public Sub Register()

        Dim errorMessage As String = ""
        Dim data As PersonalInfoData = ValidateForm(errorMessage)

        If data Is Nothing Then
            ShowAlert(errorMessage)
            Exit Sub
        End If


        Dim query As String = "INSERT INTO dbo.PersonalInformation " &
      "(FirstName, MiddleName, LastName, DisplayName, BirthDate, Gender, CivilStatus, Nationality, PlaceOfBirth, Email, Contact, Address, EmergencyName, EmergencyContact) " &
      "VALUES (@FirstName, @MiddleName, @LastName, @DisplayName, @BirthDate, @Gender, @CivilStatus, @Nationality, @PlaceOfBirth, @Email, @Contact, @Address, @EmergencyName, @EmergencyContact)"

        ' Add SQL Parameters
        CONNECT.AddParam("@FirstName", data.FirstName)
        CONNECT.AddParam("@MiddleName", data.MiddleName)
        CONNECT.AddParam("@LastName", data.LastName)
        CONNECT.AddParam("@DisplayName", data.DisplayName)
        CONNECT.AddParam("@BirthDate", data.BirthDate)
        CONNECT.AddParam("@Gender", data.Gender)
        CONNECT.AddParam("@CivilStatus", data.CivilStatus)
        CONNECT.AddParam("@Email", data.Email)
        CONNECT.AddParam("@Contact", data.Contact)
        CONNECT.AddParam("@Address", data.Address)
        CONNECT.AddParam("@Nationality", data.Nationality)
        CONNECT.AddParam("@PlaceOfBirth", data.PlaceOfBirth)
        CONNECT.AddParam("@EmergencyName", data.EmergencyName)
        CONNECT.AddParam("@EmergencyContact", data.EmergencyContact)


        ' Execute Query
        If CONNECT.Query(query) Then

            ShowAlert("Successfully Registered!")

            ResetForm()
            LoadRecords()

        Else

            ShowAlert(BuildDatabaseErrorMessage("save the record"))

        End If

    End Sub


    ' ==========================================
    ' UPDATE RECORD (values come from the form)
    ' ==========================================
    Public Sub UpdateRecord()

        If Not IsEditing Then
            ' Fallback: never update without a selected record.
            Register()
            Exit Sub
        End If


        Dim errorMessage As String = ""
        Dim data As PersonalInfoData = ValidateForm(errorMessage)

        If data Is Nothing Then
            ShowAlert(errorMessage)
            Exit Sub
        End If


        Dim query As String = "UPDATE dbo.PersonalInformation SET " &
            "FirstName = @FirstName, " &
            "MiddleName = @MiddleName, " &
            "LastName = @LastName, " &
            "DisplayName = @DisplayName, " &
            "BirthDate = @BirthDate, " &
            "Gender = @Gender, " &
            "CivilStatus = @CivilStatus, " &
            "Nationality = @Nationality, " &
            "PlaceOfBirth = @PlaceOfBirth, " &
            "Email = @Email, " &
            "Contact = @Contact, " &
            "Address = @Address, " &
            "EmergencyName = @EmergencyName, " &
            "EmergencyContact = @EmergencyContact " &
            "WHERE ID = @ID"

        ' Add SQL Parameters
        CONNECT.AddParam("@FirstName", data.FirstName)
        CONNECT.AddParam("@MiddleName", data.MiddleName)
        CONNECT.AddParam("@LastName", data.LastName)
        CONNECT.AddParam("@DisplayName", data.DisplayName)
        CONNECT.AddParam("@BirthDate", data.BirthDate)
        CONNECT.AddParam("@Gender", data.Gender)
        CONNECT.AddParam("@CivilStatus", data.CivilStatus)
        CONNECT.AddParam("@Nationality", data.Nationality)
        CONNECT.AddParam("@PlaceOfBirth", data.PlaceOfBirth)
        CONNECT.AddParam("@Email", data.Email)
        CONNECT.AddParam("@Contact", data.Contact)
        CONNECT.AddParam("@Address", data.Address)
        CONNECT.AddParam("@EmergencyName", data.EmergencyName)
        CONNECT.AddParam("@EmergencyContact", data.EmergencyContact)
        CONNECT.AddParam("@ID", EditID)


        ' Execute UPDATE
        If CONNECT.Query(query) Then

            ShowAlert("Record successfully updated!")

            ResetForm()
            LoadRecords()

        Else

            ShowAlert(BuildDatabaseErrorMessage("update the record"))

        End If

    End Sub


    ' ==========================================
    ' LOAD RECORDS
    ' ==========================================
    Public Sub LoadRecords()

        If CONNECT.Query("SELECT * FROM dbo.PersonalInformation ORDER BY ID DESC") Then

            gvRecords.DataSource = CONNECT.Data.Tables(0)
            gvRecords.DataBind()

        Else

            gvRecords.DataSource = Nothing
            gvRecords.DataBind()

            If Not String.IsNullOrEmpty(CONNECT.LastError) Then
                ShowAlert("Unable to load records. " & CONNECT.LastError)
            End If

        End If

    End Sub


    ' ==========================================
    ' GRIDVIEW: LOAD SELECTED RECORD INTO FORM
    ' ==========================================
    Protected Sub gvRecords_RowCommand(ByVal sender As Object, ByVal e As GridViewCommandEventArgs)

        If e.CommandName <> "EditRecord" AndAlso e.CommandName <> "DeleteRecord" Then
            Exit Sub
        End If

        Dim id As Integer

        If Not Integer.TryParse(Convert.ToString(e.CommandArgument), id) OrElse id <= 0 Then
            ShowAlert("The selected record could not be identified.")
            Exit Sub
        End If

        If e.CommandName = "EditRecord" Then
            LoadRecordForEdit(id)
        Else
            DeleteRecord(id)
        End If

    End Sub


    Private Sub LoadRecordForEdit(ByVal id As Integer)

        ClearForm()

        CONNECT.AddParam("@ID", id)

        If Not CONNECT.Query("SELECT * FROM dbo.PersonalInformation WHERE ID = @ID") Then

            ResetForm()

            If Not String.IsNullOrEmpty(CONNECT.LastError) Then
                ShowAlert("Unable to load the selected record. " & CONNECT.LastError)
            Else
                ShowAlert("The selected record could not be found.")
            End If

            Exit Sub

        End If


        Try

            Dim row As DataRow = CONNECT.Data.Tables(0).Rows(0)

            ' SafeText / FormatDateForInput keep unexpected database values
            ' from crashing the page when they are placed in the textboxes.
            txtFirstName.Text = SafeText(row("FirstName"))
            txtMiddleName.Text = SafeText(row("MiddleName"))
            txtLastName.Text = SafeText(row("LastName"))
            txtDisplayName.Text = SafeText(row("DisplayName"))
            txtBirthDate.Text = FormatDateForInput(row("BirthDate"))

            txtNationality.Text = SafeText(row("Nationality"))
            txtPlaceOfBirth.Text = SafeText(row("PlaceOfBirth"))
            txtEmail.Text = SafeText(row("Email"))
            txtContact.Text = SafeText(row("Contact"))
            txtAddress.Text = SafeText(row("Address"))
            txtEmergencyName.Text = SafeText(row("EmergencyName"))
            txtEmergencyContact.Text = SafeText(row("EmergencyContact"))

            SelectGender(SafeText(row("Gender")))
            SelectCivilStatus(SafeText(row("CivilStatus")))

            EditID = id
            UpdateFormMode()
            FocusEditForm()

        Catch ex As Exception

            ' Fallback: if a stored value cannot be read, do not leave the
            ' form in a half-loaded edit state.
            ResetForm()
            ShowAlert("The selected record could not be displayed because it contains an invalid value. " & ex.Message)

        End Try

    End Sub


    ' Bring the form into view after the user clicks Edit in the grid.
    Private Sub FocusEditForm()

        ClientScript.RegisterStartupScript(
            Me.GetType(),
            "focusEditForm",
            "var f=document.getElementById('" & txtFirstName.ClientID & "'); if(f){f.focus();}",
            True)

    End Sub


    Private Sub SelectGender(ByVal value As String)

        rblGender.ClearSelection()

        If value = "" Then
            Exit Sub
        End If

        Dim item As ListItem = rblGender.Items.FindByValue(value)

        If item IsNot Nothing Then
            item.Selected = True
        End If

    End Sub


    Private Sub SelectCivilStatus(ByVal value As String)

        Dim item As ListItem = ddlCivilStatus.Items.FindByValue(value)

        If item IsNot Nothing Then
            ddlCivilStatus.SelectedValue = value
        Else
            ddlCivilStatus.SelectedIndex = 0
        End If

    End Sub


    ' ==========================================
    ' DELETE RECORD
    ' ==========================================
    Private Sub DeleteRecord(ByVal id As Integer)

        CONNECT.AddParam("@ID", id)

        If CONNECT.Query("DELETE FROM dbo.PersonalInformation WHERE ID = @ID") Then

            If EditID = id Then
                ResetForm()
            End If

            LoadRecords()
            ShowAlert("Record successfully deleted!")

        Else

            ShowAlert(BuildDatabaseErrorMessage("delete the record"))

        End If

    End Sub


    ' ==========================================
    ' VALIDATION: BUILD A TYPED RECORD FROM THE FORM
    ' ==========================================
    Private Function ValidateForm(ByRef errorMessage As String) As PersonalInfoData

        errorMessage = ""

        Dim firstName As String = txtFirstName.Text.Trim()
        Dim middleName As String = txtMiddleName.Text.Trim()
        Dim lastName As String = txtLastName.Text.Trim()
        Dim displayName As String = txtDisplayName.Text.Trim()
        Dim nationality As String = txtNationality.Text.Trim()
        Dim placeOfBirth As String = txtPlaceOfBirth.Text.Trim()
        Dim email As String = txtEmail.Text.Trim()
        Dim contact As String = txtContact.Text.Trim()
        Dim address As String = txtAddress.Text.Trim()
        Dim emergencyName As String = txtEmergencyName.Text.Trim()
        Dim emergencyContact As String = txtEmergencyContact.Text.Trim()
        Dim birthText As String = txtBirthDate.Text.Trim()


        ' Required Fields
        If firstName = "" OrElse
           lastName = "" OrElse
           displayName = "" Then

            errorMessage = "Please fill in the required fields: First Name, Last Name, and Display Name."
            Return Nothing

        End If


        ' Length checks (prevents SQL truncation / data type insert errors)
        If firstName.Length > 100 Then
            errorMessage = "First Name cannot be longer than 100 characters."
            Return Nothing
        End If

        If middleName.Length > 100 Then
            errorMessage = "Middle Name cannot be longer than 100 characters."
            Return Nothing
        End If

        If lastName.Length > 100 Then
            errorMessage = "Last Name cannot be longer than 100 characters."
            Return Nothing
        End If

        If displayName.Length > 100 Then
            errorMessage = "Display Name cannot be longer than 100 characters."
            Return Nothing
        End If

        If nationality.Length > 100 Then
            errorMessage = "Nationality cannot be longer than 100 characters."
            Return Nothing
        End If

        If placeOfBirth.Length > 255 Then
            errorMessage = "Place of Birth cannot be longer than 255 characters."
            Return Nothing
        End If

        If address.Length > 500 Then
            errorMessage = "Home Address cannot be longer than 500 characters."
            Return Nothing
        End If

        If emergencyName.Length > 200 Then
            errorMessage = "Emergency Name cannot be longer than 200 characters."
            Return Nothing
        End If


        ' Email Address (Optional)
        If email <> "" Then

            If email.Length > 255 Then
                errorMessage = "Email Address cannot be longer than 255 characters."
                Return Nothing
            End If

            If Not Regex.IsMatch(email, "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$") Then
                errorMessage = "Please enter a valid email address, such as username@gmail.com."
                Return Nothing
            End If

        End If


        ' Contact Number (Optional)
        If contact <> "" Then

            If Not Regex.IsMatch(contact, "^09[0-9]{9}$") Then
                errorMessage = "Contact Number must contain exactly 11 digits and start with 09."
                Return Nothing
            End If

        End If


        ' Emergency Contact Number (Optional)
        If emergencyContact <> "" Then

            If Not Regex.IsMatch(emergencyContact, "^09[0-9]{9}$") Then
                errorMessage = "Emergency Contact must contain exactly 11 digits and start with 09."
                Return Nothing
            End If

        End If


        ' Birth Date: accept only a real calendar date.
        Dim birthDate As Object = DBNull.Value

        If birthText <> "" Then

            Dim parsedDate As DateTime

            If Not TryParseDateInput(birthText, parsedDate) Then
                errorMessage = "Please enter a valid date of birth, for example 1999-12-31."
                Return Nothing
            End If

            If parsedDate.Date > DateTime.Today Then
                errorMessage = "Date of birth cannot be in the future."
                Return Nothing
            End If

            If parsedDate.Date < New DateTime(1900, 1, 1) Then
                errorMessage = "Date of birth must be on or after January 1, 1900."
                Return Nothing
            End If

            birthDate = parsedDate.Date

        End If


        Dim data As New PersonalInfoData()

        data.FirstName = firstName
        data.LastName = lastName
        data.DisplayName = displayName
        data.BirthDate = birthDate

        data.MiddleName = ToDbValue(middleName)
        data.Nationality = ToDbValue(nationality)
        data.PlaceOfBirth = ToDbValue(placeOfBirth)
        data.Email = ToDbValue(email)
        data.Contact = ToDbValue(contact)
        data.Address = ToDbValue(address)
        data.EmergencyName = ToDbValue(emergencyName)
        data.EmergencyContact = ToDbValue(emergencyContact)
        data.Gender = ToDbValue(rblGender.SelectedValue)
        data.CivilStatus = ToDbValue(ddlCivilStatus.SelectedValue)

        Return data

    End Function


    ' Accepts the HTML5 date value (yyyy-MM-dd) as well as a few common
    ' typed formats, but only when the result is a real calendar date.
    Private Function TryParseDateInput(ByVal text As String, ByRef result As DateTime) As Boolean

        If text Is Nothing Then
            Return False
        End If

        text = text.Trim()

        If text = "" Then
            Return False
        End If

        Dim formats As String() = {
            "yyyy-MM-dd",
            "MM/dd/yyyy",
            "M/d/yyyy",
            "yyyy/MM/dd",
            "dd/MM/yyyy",
            "d/M/yyyy"
        }

        Return DateTime.TryParseExact(
            text,
            formats,
            CultureInfo.InvariantCulture,
            DateTimeStyles.None,
            result)

    End Function


    Private Function ToDbValue(ByVal value As String) As Object

        If value Is Nothing OrElse value.Trim() = "" Then
            Return DBNull.Value
        End If

        Return value.Trim()

    End Function


    ' Safely reads a database value into a textbox.
    Private Function SafeText(ByVal value As Object) As String

        If value Is Nothing OrElse Convert.IsDBNull(value) Then
            Return ""
        End If

        Try
            Return Convert.ToString(value).Trim()
        Catch
            Return ""
        End Try

    End Function


    ' Safely formats a stored date for the HTML5 date input. If the stored
    ' value is not a valid date, the textbox is left blank instead of crashing.
    Private Function FormatDateForInput(ByVal value As Object) As String

        If value Is Nothing OrElse Convert.IsDBNull(value) Then
            Return ""
        End If

        Try

            If TypeOf value Is DateTime Then
                Return DirectCast(value, DateTime).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)
            End If

            Dim text As String = SafeText(value)
            Dim parsed As DateTime

            If text <> "" AndAlso DateTime.TryParse(text, CultureInfo.InvariantCulture, DateTimeStyles.None, parsed) Then
                Return parsed.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture)
            End If

            Return ""

        Catch
            Return ""
        End Try

    End Function


    Private Function BuildDatabaseErrorMessage(ByVal action As String) As String

        Dim message As String =
            "Unable to " & action & ". Please check that every field has a valid value and try again."

        If Not String.IsNullOrEmpty(CONNECT.LastError) Then
            message &= " Details: " & CONNECT.LastError.Trim()
        End If

        Return message

    End Function


    ' Strongly typed container used while validating the form.
    Private Class PersonalInfoData

        Public FirstName As String = ""
        Public MiddleName As Object = DBNull.Value
        Public LastName As String = ""
        Public DisplayName As String = ""
        Public BirthDate As Object = DBNull.Value
        Public Gender As Object = DBNull.Value
        Public CivilStatus As Object = DBNull.Value
        Public Nationality As Object = DBNull.Value
        Public PlaceOfBirth As Object = DBNull.Value
        Public Email As Object = DBNull.Value
        Public Contact As Object = DBNull.Value
        Public Address As Object = DBNull.Value
        Public EmergencyName As Object = DBNull.Value
        Public EmergencyContact As Object = DBNull.Value

    End Class

End Class
