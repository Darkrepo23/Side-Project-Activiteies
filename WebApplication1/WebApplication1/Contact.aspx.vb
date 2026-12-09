Public Class Contact
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub SendButton_Click(ByVal sender As Object, ByVal e As System.EventArgs)
        Dim name As String = NameTextBox.Text.Trim()

        If name = "" Then
            StatusPanel.CssClass = "alert alert-danger alert-dismissible fade show mt-3"
            StatusLabel.Text = "Please enter your name before sending."
        Else
            StatusPanel.CssClass = "alert alert-success alert-dismissible fade show mt-3"
            StatusLabel.Text = "Thank you, " & Server.HtmlEncode(name) & "! Your message has been received."

            NameTextBox.Text = ""
            EmailTextBox.Text = ""
            MessageTextBox.Text = ""
        End If

        StatusPanel.Visible = True
    End Sub

End Class
