<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Register.aspx.vb" Inherits="_0231820WSP_TASK.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 48px;
        }
        .auto-style3 {
            width: 122px;
        }
        .auto-style4 {
            height: 48px;
            width: 122px;
        }
        .auto-style5 {
            font-size: xx-large;
            font-family: "Yu Gothic UI Semibold";
            font-weight: bold;
        }
        .auto-style6 {
            font-family: "Yu Gothic UI Semibold";
            font-weight: bold;
            font-size: xx-large;
            border-left-color: #A0A0A0;
            border-right-color: #C0C0C0;
            border-top-color: #A0A0A0;
            border-bottom-color: #C0C0C0;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Wizard ID="Wizard1" runat="server" ActiveStepIndex="0" DisplaySideBar="False" Width="565px">
        <WizardSteps>
            <asp:WizardStep runat="server" title="Student Information">
                <span class="auto-style5">Student Information</span><br class="auto-style5" />
                <table class="auto-style1">
                    <tr>
                        <td class="auto-style3">Student Name:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvStudentName" runat="server" ControlToValidate="txtStudentName" Display="Dynamic" ErrorMessage="Student name is required.">*</asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revStudentName" runat="server" ControlToValidate="txtStudentName" Display="Dynamic" ErrorMessage="Student name must contain letters only." ValidationExpression="^[A-Za-z ]+$">Invalid name</asp:RegularExpressionValidator>
                            <asp:TextBox ID="txtStudentName" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style4">University ID:</td>
                        <td class="auto-style2">
                            <asp:RequiredFieldValidator ID="rfvUniversityID" runat="server" ControlToValidate="txtUniversityID" ErrorMessage="University ID is required.">*</asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revUniversityID" runat="server" ControlToValidate="txtUniversityID" ErrorMessage="University ID must contain exactly 8 digits." ValidationExpression="^\d{8}$">Invalid ID</asp:RegularExpressionValidator>
                            <asp:TextBox ID="txtUniversityID" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Email Address:</td>
                        <td>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter a valid email address." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">Invalid email</asp:RegularExpressionValidator>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email address is required.">*</asp:RequiredFieldValidator>
                            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Faculty:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvFaculty" runat="server" ControlToValidate="ddlFaculty" ErrorMessage="Please select a faculty." InitialValue="&quot;&quot;">*</asp:RequiredFieldValidator>
                            <asp:DropDownList ID="ddlFaculty" runat="server">
                                <asp:ListItem>Select Faculty</asp:ListItem>
                                <asp:ListItem>IT</asp:ListItem>
                                <asp:ListItem>Engineering</asp:ListItem>
                                <asp:ListItem>Medicine</asp:ListItem>
                                <asp:ListItem>Law</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Study Year:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvStudyYear" runat="server" ControlToValidate="rblStudyYear" ErrorMessage="Please select your study year.">*</asp:RequiredFieldValidator>
                            <asp:RadioButtonList ID="rblStudyYear" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1">First</asp:ListItem>
                                <asp:ListItem Value="2">Second</asp:ListItem>
                                <asp:ListItem Value="3">Third</asp:ListItem>
                                <asp:ListItem Value="4">Foruth</asp:ListItem>
                                <asp:ListItem Value="5">Fifth (or higher)</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                </table>
            </asp:WizardStep>
            <asp:WizardStep runat="server" title="Workshop Selection">
                <asp:CheckBoxList ID="cblWorkshops" runat="server" Height="174px" Width="305px" AutoPostBack="True">
                    <asp:ListItem Value="15">Web Development ( 15 JDs)</asp:ListItem>
                    <asp:ListItem Value="12">Database Systems ( 12 JDs )</asp:ListItem>
                    <asp:ListItem Value="20"> Cybersecurity ( 20 JDs )</asp:ListItem>
                    <asp:ListItem Value="25">Artificial Intelligence ( 25 JDs )</asp:ListItem>
                    <asp:ListItem Value="18">Cloud Computing ( 18 JDs )</asp:ListItem>
                </asp:CheckBoxList>
                <asp:CustomValidator ID="cvWorkshops" runat="server" Display="Dynamic" ErrorMessage="Please select at least one workshop." ValidateEmptyText="True">Please select at least one workshop.</asp:CustomValidator>
                <asp:Label ID="lblSelectedWorkshops" runat="server" Text="No workshops selected."></asp:Label>
                <asp:Label ID="lblWorkshopTotal" runat="server" Text="Workshop Total: 0 JOD"></asp:Label>
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Additional Services">
                <asp:CheckBoxList ID="cblServices" runat="server" AutoPostBack="True">
                    <asp:ListItem Value="5">Printed Training Materials (5 JOD)</asp:ListItem>
                    <asp:ListItem Value="7">Lunch Package (7 JOD)</asp:ListItem>
                    <asp:ListItem Value="3">Certificate Printing (3 JOD)</asp:ListItem>
                    <asp:ListItem Value="4">Transportation (4 JOD)</asp:ListItem>
                </asp:CheckBoxList>
                <asp:Label ID="lblServicesTotal" runat="server" Text="Services Total: 0 JOD"></asp:Label>
                <asp:DropDownList ID="ddlRegistrationType" runat="server">
                    <asp:ListItem Value="Regular">Regular Registration</asp:ListItem>
                    <asp:ListItem Value="Early">Early Registration (10% discount)</asp:ListItem>
                </asp:DropDownList>
                <asp:Label ID="lblSelectedServices" runat="server" Text="No services selected."></asp:Label>
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Seldction Review and Csot calculator">
                <span class="auto-style6">Registration Review</span><br />
                <asp:Label ID="lblReviewName" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewID" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewEmail" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewFaculty" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewYear" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewWorkshops" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewWorkshopTotal" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewServices" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewServicesTotal" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewRegistrationType" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewDiscount" runat="server" Text="Label"></asp:Label>
                <asp:Label ID="lblReviewFinalAmount" runat="server" Text="Label"></asp:Label>
            </asp:WizardStep>
        </WizardSteps>
    </asp:Wizard>
    
    </div>
    </div>
</asp:Content>
