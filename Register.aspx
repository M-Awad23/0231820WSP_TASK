<%@ Page Title="Register" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Register.aspx.vb" Inherits="_0231820WSP_TASK.Register" %>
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
        .auto-style7 {
            font-size: xx-large;
        }
        .auto-style8 {
            font-size: xx-large;
            font-weight: bold;
        }
        .auto-style9 {
            font-size: large;
            color: #000080;
            font-weight: bold;
            border: 2px solid #E6E2D8;
            background-color: #F7F6F3;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:Wizard ID="Wizard1" runat="server" ActiveStepIndex="0" DisplaySideBar="False" Width="897px" BackColor="#E6E2D8" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" Font-Names="Verdana" Font-Size="0.8em">
        <FinishNavigationTemplate>
            <asp:Button ID="FinishPreviousButton" runat="server" BackColor="White" BorderColor="#C5BBAF" BorderStyle="Solid" BorderWidth="1px" CausesValidation="False" CommandName="MovePrevious" Font-Names="Verdana" Font-Size="0.8em" ForeColor="#1C5E55" Text="Previous" />
            <asp:Button ID="FinishButton" runat="server" BackColor="White" BorderColor="#C5BBAF" BorderStyle="Solid" BorderWidth="1px" CommandName="MoveComplete" Font-Names="Verdana" Font-Size="0.8em" ForeColor="#1C5E55" Text="Finish" />
        </FinishNavigationTemplate>
        <HeaderStyle BackColor="#666666" BorderColor="#E6E2D8" BorderStyle="Solid" BorderWidth="2px" Font-Bold="True" Font-Size="0.9em" ForeColor="White" HorizontalAlign="Center" />
        <NavigationButtonStyle BackColor="White" BorderColor="#C5BBAF" BorderStyle="Solid" BorderWidth="1px" Font-Names="Verdana" Font-Size="0.8em" ForeColor="#1C5E55" />
        <SideBarButtonStyle ForeColor="White" />
        <SideBarStyle BackColor="#1C5E55" Font-Size="0.9em" VerticalAlign="Top" />
        <StartNavigationTemplate>
            <asp:Button ID="StartNextButton" runat="server" BackColor="White" BorderColor="#C5BBAF" BorderStyle="Solid" BorderWidth="1px" CommandName="MoveNext" Font-Names="Verdana" Font-Size="0.8em" ForeColor="#1C5E55" Text="Next" ValidationGroup="RegGroup" />
        </StartNavigationTemplate>
        <StepNavigationTemplate>
            <asp:Button ID="StepPreviousButton" runat="server" BackColor="White" BorderColor="#C5BBAF" BorderStyle="Solid" BorderWidth="1px" CausesValidation="False" CommandName="MovePrevious" Font-Names="Verdana" Font-Size="0.8em" ForeColor="#1C5E55" Text="Previous" />
            <asp:Button ID="StepNextButton" runat="server" BackColor="White" BorderColor="#C5BBAF" BorderStyle="Solid" BorderWidth="1px" CommandName="MoveNext" Font-Names="Verdana" Font-Size="0.8em" ForeColor="#1C5E55" Text="Next" ValidationGroup="RegGroup" />
        </StepNavigationTemplate>
        <StepStyle BackColor="#F7F6F3" BorderColor="#E6E2D8" BorderStyle="Solid" BorderWidth="2px" />
        <WizardSteps>
            <asp:WizardStep runat="server" title="Student Information">
                <span class="auto-style5">Student Information</span><br class="auto-style5" />
                <table class="auto-style1">
                    <tr>
                        <td class="auto-style3">Student Name:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvStudentName" runat="server" ControlToValidate="txtStudentName" Display="Dynamic" ErrorMessage="Student name is required." style="color: #FF0000" ValidationGroup="RegGroup">*</asp:RequiredFieldValidator>
                            <asp:TextBox ID="txtStudentName" runat="server"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="revStudentName" runat="server" ControlToValidate="txtStudentName" Display="Dynamic" ErrorMessage="Student name must contain letters only." ValidationExpression="^[A-Za-z ]+$" style="color: #FF0000" ValidationGroup="RegGroup">Invalid name</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style4">University ID:</td>
                        <td class="auto-style2">
                            <asp:RequiredFieldValidator ID="rfvUniversityID" runat="server" ControlToValidate="txtUniversityID" ErrorMessage="University ID is required." style="color: #FF0000" ValidationGroup="RegGroup">*</asp:RequiredFieldValidator>
                            <asp:TextBox ID="txtUniversityID" runat="server"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="revUniversityID" runat="server" ControlToValidate="txtUniversityID" ErrorMessage="University ID must contain exactly 8 digits." ValidationExpression="^\d{8}$" style="color: #FF0000" ValidationGroup="RegGroup">Invalid ID</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Email Address:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email address is required." style="color: #FF0000" ValidationGroup="RegGroup">*</asp:RequiredFieldValidator>
                            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter a valid email address." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic" style="color: #FF0000" ValidationGroup="RegGroup">Invalid email</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style3">Faculty:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvFaculty" runat="server" ControlToValidate="ddlFaculty" ErrorMessage="Please select a faculty." InitialValue="&quot;&quot;" style="color: #FF0000" ValidationGroup="RegGroup">*</asp:RequiredFieldValidator>
                            <asp:DropDownList ID="ddlFaculty" runat="server">
                                <asp:ListItem Value="&quot;&quot;">Select Faculty</asp:ListItem>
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
                            <asp:RequiredFieldValidator ID="rfvStudyYear" runat="server" ControlToValidate="rblStudyYear" ErrorMessage="Please select your study year." style="color: #FF0000" ValidationGroup="RegGroup">*</asp:RequiredFieldValidator>
                            <asp:RadioButtonList ID="rblStudyYear" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1">First</asp:ListItem>
                                <asp:ListItem Value="2">Second</asp:ListItem>
                                <asp:ListItem Value="3">Third</asp:ListItem>
                                <asp:ListItem Value="4">Foruth</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                </table>
            </asp:WizardStep>
            <asp:WizardStep runat="server" title="Workshop Selection">
                <span class="auto-style7"><b>Select Workshops<br /></b></span>
                <asp:CheckBoxList ID="cblWorkshops" runat="server" Height="174px" Width="305px" AutoPostBack="True" style="border: 1px solid #C5BBAF; padding: 1px 4px">
                    <asp:ListItem Value="15">Web Development ( 15 JDs)</asp:ListItem>
                    <asp:ListItem Value="12">Database Systems ( 12 JDs )</asp:ListItem>
                    <asp:ListItem Value="20"> Cybersecurity ( 20 JDs )</asp:ListItem>
                    <asp:ListItem Value="25">Artificial Intelligence ( 25 JDs )</asp:ListItem>
                    <asp:ListItem Value="18">Cloud Computing ( 18 JDs )</asp:ListItem>
                </asp:CheckBoxList>
                <br />
                <asp:Label ID="lblSelectedWorkshops" runat="server" Text="No workshops selected."></asp:Label>
                <br />
                <br />
                <asp:CustomValidator ID="cvWorkshops" runat="server" Display="Dynamic" ErrorMessage="Please select at least one workshop." ValidateEmptyText="True" style="color: #CC0000; text-transform: uppercase; font-weight: 700" ValidationGroup="RegGroup">Please select at least one workshop.</asp:CustomValidator>
                <br />
                <br />
                <asp:Label ID="lblWorkshopTotal" runat="server" Text="Workshop Total: 0 JOD" style="font-weight: 700; font-size: large; border-style: double; border-width: 3px; padding: 1px 4px"></asp:Label>
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Additional Services">
                <span class="auto-style8">Select Services<b><br /> </b></span>
                <asp:CheckBoxList ID="cblServices" runat="server" AutoPostBack="True" style="border-style: solid; border-width: 1px; padding: 1px 4px">
                    <asp:ListItem Value="5">Printed Training Materials (5 JOD)</asp:ListItem>
                    <asp:ListItem Value="7">Lunch Package (7 JOD)</asp:ListItem>
                    <asp:ListItem Value="3">Certificate Printing (3 JOD)</asp:ListItem>
                    <asp:ListItem Value="4">Transportation (4 JOD)</asp:ListItem>
                </asp:CheckBoxList>
                <br />
                <asp:DropDownList ID="ddlRegistrationType" runat="server">
                    <asp:ListItem Value="Regular">Regular Registration</asp:ListItem>
                    <asp:ListItem Value="Early">Early Registration (10% discount)</asp:ListItem>
                </asp:DropDownList>
                <br />
                <br />
                <asp:Label ID="lblSelectedServices" runat="server" Text="No services selected."></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblServicesTotal" runat="server" Text="Services Total: 0 JOD" style="font-size: large; font-weight: 700; border-style: double; border-width: 3px; padding: 1px 4px"></asp:Label>
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Seldction Review and Csot calculator">
                <span class="auto-style6">Registration Review</span><br /><span class="auto-style9">Student Details</span><br />
                <asp:Label ID="lblReviewName" runat="server" Text="Label"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewID" runat="server" Text="Label"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewEmail" runat="server" Text="Label"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewFaculty" runat="server" Text="Label"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewYear" runat="server" Text="Label"></asp:Label>
                <br />
                <br />
                <span class="auto-style9">Selected Workshops</span><br />
                <asp:Label ID="lblReviewWorkshops" runat="server" Text="Label"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewWorkshopTotal" runat="server" Text="Label" style="font-weight: 700"></asp:Label>
                <br />
                <br />
                <span class="auto-style9">Selected Services</span><br />
                <asp:Label ID="lblReviewServices" runat="server" Text="Label"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewServicesTotal" runat="server" Text="Label" style="font-weight: 700"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewRegistrationType" runat="server" Text="Label" style="font-weight: 700"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewDiscount" runat="server" Text="Label" style="font-weight: 700"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblReviewFinalAmount" runat="server" Text="Label" style="color: #808000; font-size: xx-large; font-weight: 700"></asp:Label>
            </asp:WizardStep>
        </WizardSteps>

    </asp:Wizard>
            <asp:ValidationSummary ID="vsRegistration" runat="server" ForeColor="Red" HeaderText="Please fix the following:" ValidationGroup="RegGroup" />

    </div>
    </div>
</asp:Content>
