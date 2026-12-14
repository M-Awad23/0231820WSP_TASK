Public Class Register
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub Wizard1_FinishButtonClick(sender As Object, e As WizardNavigationEventArgs) Handles Wizard1.FinishButtonClick

    End Sub

    Protected Sub cvWorkshops_ServerValidate(source As Object, args As ServerValidateEventArgs) Handles cvWorkshops.ServerValidate
        args.IsValid = False

        For Each item As ListItem In cblWorkshops.Items
            If item.Selected Then
                args.IsValid = True
                Exit For
            End If
        Next
    End Sub
End Class