Public Class Register
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub Wizard1_FinishButtonClick(
    sender As Object,
    e As WizardNavigationEventArgs
) Handles Wizard1.FinishButtonClick

        Dim workshopTotal As Decimal = CalculateWorkshopTotal()
        Dim servicesTotal As Decimal = CalculateServicesTotal()
        Dim discount As Decimal = CalculateDiscount(workshopTotal)
        Dim finalAmount As Decimal =
        CalculateFinalAmount(workshopTotal, servicesTotal, discount)

        Session("StudentName") = txtStudentName.Text
        Session("UniversityID") = txtUniversityID.Text
        Session("Email") = txtEmail.Text
        Session("Faculty") = ddlFaculty.SelectedItem.Text
        Session("StudyYear") = rblStudyYear.SelectedItem.Text

        Session("Workshops") = GetSelectedItems(cblWorkshops)
        Session("WorkshopTotal") = workshopTotal

        Session("Services") = GetSelectedItems(cblServices)
        Session("ServicesTotal") = servicesTotal

        Session("RegistrationType") = ddlRegistrationType.SelectedItem.Text
        Session("Discount") = discount
        Session("FinalAmount") = finalAmount

        Response.Redirect("Summary.aspx")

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
    Private Sub UpdateReview()

        Dim workshopTotal As Decimal = CalculateWorkshopTotal()
        Dim servicesTotal As Decimal = CalculateServicesTotal()

        Dim discount As Decimal =
        CalculateDiscount(workshopTotal)

        Dim finalAmount As Decimal =
        CalculateFinalAmount(workshopTotal, servicesTotal, discount)

        lblReviewName.Text = "Student Name: " & txtStudentName.Text
        lblReviewID.Text = "University ID: " & txtUniversityID.Text
        lblReviewEmail.Text = "Email: " & txtEmail.Text
        lblReviewFaculty.Text = "Faculty: " & ddlFaculty.SelectedItem.Text
        lblReviewYear.Text = "Study Year: " & rblStudyYear.SelectedItem.Text

        lblReviewWorkshops.Text = GetSelectedItems(cblWorkshops)
        lblReviewWorkshopTotal.Text =
        "Workshop Total: " & workshopTotal.ToString("0.00") & " JOD"

        lblReviewServices.Text = GetSelectedItems(cblServices)
        lblReviewServicesTotal.Text =
        "Services Total: " & servicesTotal.ToString("0.00") & " JOD"

        lblReviewRegistrationType.Text =
        "Registration Type: " & ddlRegistrationType.SelectedItem.Text

        lblReviewDiscount.Text =
        "Discount: " & discount.ToString("0.00") & " JOD"

        lblReviewFinalAmount.Text =
        "Final Amount: " & finalAmount.ToString("0.00") & " JOD"

    End Sub


    Private Function GetSelectedItems(list As CheckBoxList) As String
        Dim selected As New List(Of String)
        For Each item As ListItem In list.Items
            If item.Selected Then selected.Add(item.Text.Trim())
        Next
        If selected.Count = 0 Then Return "None selected."
        Return String.Join("<br />", selected)
    End Function
    Private Function CalculateFinalAmount(
    workshopTotal As Decimal,
    servicesTotal As Decimal,
    discount As Decimal
) As Decimal

        Return workshopTotal + servicesTotal - discount

    End Function

    Protected Sub Wizard1_ActiveStepChanged(
    sender As Object,
    e As EventArgs
) Handles Wizard1.ActiveStepChanged

        If Wizard1.ActiveStepIndex = 3 Then
            UpdateReview()
        End If

    End Sub

    Protected Sub ddlFaculty_SelectedIndexChanged(sender As Object, e As EventArgs) Handles ddlFaculty.SelectedIndexChanged

    End Sub

    Protected Sub rblStudyYear_SelectedIndexChanged(sender As Object, e As EventArgs) Handles rblStudyYear.SelectedIndexChanged

    End Sub

    Protected Sub Wizard1_NextButtonClick(sender As Object, e As WizardNavigationEventArgs) Handles Wizard1.NextButtonClick
        If Not Page.IsValid Then e.Cancel = True
    End Sub
End Class