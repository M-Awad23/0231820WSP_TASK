Public Class Summary
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If IsPostBack Then Return

        If Session("StudentName") Is Nothing Then
            pnlDetails.Visible = False
            lblConfirmation.ForeColor = System.Drawing.Color.Firebrick
            lblConfirmation.Text = "No completed registration was found. Please complete the registration first."
            Return
        End If

        lblConfirmation.Text = "Your registration has been completed successfully!"

        lblSummaryName.Text = Session("StudentName").ToString()
        lblSummaryID.Text = Session("UniversityID").ToString()
        lblSummaryEmail.Text = Session("Email").ToString()
        lblSummaryFaculty.Text = Session("Faculty").ToString()
        lblSummaryYear.Text = Session("StudyYear").ToString()

        lblSummaryWorkshops.Text = Session("Workshops").ToString()
        lblSummaryWorkshopTotal.Text = Convert.ToDecimal(Session("WorkshopTotal")).ToString("0.00") & " JOD"

        lblSummaryServices.Text = Session("Services").ToString()
        lblSummaryServicesTotal.Text = Convert.ToDecimal(Session("ServicesTotal")).ToString("0.00") & " JOD"

        lblSummaryRegistrationType.Text = Session("RegistrationType").ToString()
        lblSummaryDiscount.Text = Convert.ToDecimal(Session("Discount")).ToString("0.00") & " JOD"
        lblSummaryFinalAmount.Text = Convert.ToDecimal(Session("FinalAmount")).ToString("0.00") & " JOD"
    End Sub
End Class