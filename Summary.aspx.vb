Public Class Summary
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object,
                            ByVal e As System.EventArgs) Handles Me.Load

        If Not IsPostBack Then

            If Session("StudentName") Is Nothing Then

                lblConfirmation.Text =
                    "No completed registration was found."

                Return

            End If

            lblConfirmation.Text =
                "Your registration has been completed successfully!"

            lblSummaryName.Text =
                "Student Name: " & Session("StudentName").ToString()

            lblSummaryID.Text =
                "University ID: " & Session("UniversityID").ToString()

            lblSummaryEmail.Text =
                "Email: " & Session("Email").ToString()

            lblSummaryFaculty.Text =
                "Faculty: " & Session("Faculty").ToString()

            lblSummaryYear.Text =
                "Study Year: " & Session("StudyYear").ToString()

            lblSummaryWorkshops.Text =
                Session("Workshops").ToString()

            lblSummaryWorkshopTotal.Text =
                "Workshop Total: " &
                Convert.ToDecimal(Session("WorkshopTotal")).ToString("0.00") & " JOD"

            lblSummaryServices.Text =
                Session("Services").ToString()

            lblSummaryServicesTotal.Text =
                "Services Total: " &
                Convert.ToDecimal(Session("ServicesTotal")).ToString("0.00") & " JOD"

            lblSummaryRegistrationType.Text =
                "Registration Type: " & Session("RegistrationType").ToString()

            lblSummaryDiscount.Text =
                "Discount: " &
                Convert.ToDecimal(Session("Discount")).ToString("0.00") & " JOD"

            lblSummaryFinalAmount.Text =
                "Final Amount: " &
                Convert.ToDecimal(Session("FinalAmount")).ToString("0.00") & " JOD"

        End If

    End Sub

End Class