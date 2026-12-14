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

    Protected Sub cblWorkshops_SelectedIndexChanged(
    sender As Object,
    e As EventArgs
) Handles cblWorkshops.SelectedIndexChanged

        UpdateWorkshopSelection()

    End Sub




    Private Sub UpdateWorkshopSelection()

        Dim total As Integer = 0
        Dim selected As New List(Of String)

        For Each item As ListItem In cblWorkshops.Items

            If item.Selected Then

                Dim price As Integer = item.Value

                total += price

                selected.Add(item.Text.Trim())

            End If

        Next

        lblWorkshopTotal.Text = "Workshop Total: " & total & " JOD"

        If selected.Count > 0 Then
            lblSelectedWorkshops.Text =
                String.Join("<br />", selected)
        Else
            lblSelectedWorkshops.Text = "No workshops selected."
        End If

    End Sub

    Protected Sub cblServices_SelectedIndexChanged(
    sender As Object,
    e As EventArgs
) Handles cblServices.SelectedIndexChanged

        UpdateServiceSelection()

    End Sub

    Private Sub UpdateServiceSelection()

        Dim total As Integer = 0
        Dim selected As New List(Of String)

        For Each item As ListItem In cblServices.Items

            If item.Selected Then

                Dim price As Integer = Convert.ToInt32(item.Value)

                total += price

                selected.Add(item.Text.Trim())

            End If

        Next

        lblServicesTotal.Text = "Services Total: " & total & " JOD"

        If selected.Count > 0 Then
            lblSelectedServices.Text =
            String.Join("<br />", selected)
        Else
            lblSelectedServices.Text = "No services selected."
        End If

    End Sub

    Private Function CalculateWorkshopTotal() As Decimal

        Dim total As Decimal = 0

        For Each item As ListItem In cblWorkshops.Items
            If item.Selected Then
                total += Convert.ToDecimal(item.Value)
            End If
        Next

        Return total

    End Function


    Private Function CalculateServicesTotal() As Decimal

        Dim total As Decimal = 0

        For Each item As ListItem In cblServices.Items
            If item.Selected Then
                total += Convert.ToDecimal(item.Value)
            End If
        Next

        Return total

    End Function


    Private Function CalculateDiscount(workshopTotal As Decimal) As Decimal

        If ddlRegistrationType.SelectedValue = "Early" Then
            Return workshopTotal * 0.1D
        End If

        Return 0

    End Function

    Private Function CalculateFinalAmount(
    workshopTotal As Decimal,
    servicesTotal As Decimal,
    discount As Decimal
) As Decimal

        Return workshopTotal + servicesTotal - discount

    End Function
End Class