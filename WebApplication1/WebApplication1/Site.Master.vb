Public Class Site
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        SetActiveNav()
    End Sub

    Private Sub SetActiveNav()
        Dim currentPage As String = System.IO.Path.GetFileName(Request.AppRelativeCurrentExecutionFilePath)
        If String.IsNullOrEmpty(currentPage) Then currentPage = "default.aspx"
        currentPage = currentPage.ToLowerInvariant()

        SetNavState(HomeNav, currentPage = "default.aspx")
        SetNavState(AboutNav, currentPage = "about.aspx")
        SetNavState(ServicesNav, currentPage = "services.aspx")
        SetNavState(ContactNav, currentPage = "contact.aspx")
    End Sub

    Private Shared Sub SetNavState(ByVal link As System.Web.UI.HtmlControls.HtmlAnchor, ByVal isActive As Boolean)
        If isActive Then
            link.Attributes("class") = "nav-link active"
            link.Attributes("aria-current") = "page"
        Else
            link.Attributes("class") = "nav-link"
            link.Attributes.Remove("aria-current")
        End If
    End Sub

End Class
