<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Register.aspx.vb" Inherits="_0231820WSP_TASK.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 48px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Wizard ID="Wizard1" runat="server" ActiveStepIndex="1" DisplaySideBar="False" Width="565px">
        <WizardSteps>
            <asp:WizardStep runat="server" title="Student Information">
                Student Information<br />
                <table class="auto-style1">
                    <tr>
                        <td>Student Name:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvStudentName" runat="server" ControlToValidate="txtStudentName" Display="Dynamic" ErrorMessage="Student name is required.">*</asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revStudentName" runat="server" ControlToValidate="txtStudentName" Display="Dynamic" ErrorMessage="Student name must contain letters only." ValidationExpression="^[A-Za-z ]+$">Invalid name</asp:RegularExpressionValidator>
                            <asp:TextBox ID="txtStudentName" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">University ID:</td>
                        <td class="auto-style2">
                            <asp:RequiredFieldValidator ID="rfvUniversityID" runat="server" ControlToValidate="txtUniversityID" ErrorMessage="University ID is required.">*</asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revUniversityID" runat="server" ControlToValidate="txtUniversityID" ErrorMessage="University ID must contain exactly 8 digits." ValidationExpression="^\d{8}$">Invalid ID</asp:RegularExpressionValidator>
                            <asp:TextBox ID="txtUniversityID" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Email Address:</td>
                        <td>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter a valid email address." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic">Invalid email</asp:RegularExpressionValidator>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email address is required.">*</asp:RequiredFieldValidator>
                            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Faculty:</td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfvFaculty" runat="server" ControlToValidate="ddlFaculty" ErrorMessage="Please select a faculty.">*</asp:RequiredFieldValidator>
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
                        <td>Study Year:</td>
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
                <asp:CheckBoxList ID="cblWorkshops" runat="server" Height="174px" Width="305px">
                    <asp:ListItem Value="15">Web Development ( 15 JDs)</asp:ListItem>
                    <asp:ListItem Value="12">Database Systems ( 12 JDs )</asp:ListItem>
                    <asp:ListItem Value="20"> Cybersecurity ( 20 JDs )</asp:ListItem>
                    <asp:ListItem Value="25">Artificial Intelligence ( 25 JDs )</asp:ListItem>
                    <asp:ListItem Value="18">Cloud Computing ( 18 JDs )</asp:ListItem>
                </asp:CheckBoxList>
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Additional Services">
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Seldction Review and Csot calculator">
            </asp:WizardStep>
        </WizardSteps>
    </asp:Wizard>
    <div _designerregion="0">
    <asp:Wizard ID="Wizard2" runat="server" ActiveStepIndex="0" DisplaySideBar="False" Width="565px">
        <WizardSteps>
            <asp:WizardStep runat="server" title="Student Information">
                Student Information<br />
                <table class="auto-style1">
                    <tr>
                        <td>Student Name:</td>
                        <td>
                            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">University ID:</td>
                        <td class="auto-style2">
                            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Email Address:</td>
                        <td>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox3" ErrorMessage="RegularExpressionValidator" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Faculty:</td>
                        <td>
                            <asp:DropDownList ID="DropDownList1" runat="server">
                                <asp:ListItem>IT</asp:ListItem>
                                <asp:ListItem>Engineering</asp:ListItem>
                                <asp:ListItem>Medicine</asp:ListItem>
                                <asp:ListItem>Law</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td>Study Year:</td>
                        <td>
                            <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal">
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
                <asp:CheckBoxList ID="CheckBoxList1" runat="server" Height="174px" Width="305px">
                    <asp:ListItem Value="15">Web Development ( 15 JDs)</asp:ListItem>
                    <asp:ListItem Value="12">Database Systems ( 12 JDs )</asp:ListItem>
                    <asp:ListItem Value="20"> Cybersecurity ( 20 JDs )</asp:ListItem>
                    <asp:ListItem Value="25">Artificial Intelligence ( 25 JDs )</asp:ListItem>
                    <asp:ListItem Value="18">Cloud Computing ( 18 JDs )</asp:ListItem>
                </asp:CheckBoxList>
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Additional Services">
            </asp:WizardStep>
            <asp:WizardStep runat="server" Title="Seldction Review and Csot calculator">
            </asp:WizardStep>
        </WizardSteps>
    </asp:Wizard>
    <div _designerregion="0">
    </div>
    </div>
</asp:Content>
