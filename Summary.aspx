<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Summary.aspx.vb" Inherits="_0231820WSP_TASK.Summary" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
        <span><strong style="font-size: xx-large; font-family: 'Yu Gothic UI Semibold'">Registration Completed Successfully!</strong></span></p>
    
<h2>Registration Confirmation</h2>
<p>
    <asp:Label ID="lblConfirmation" runat="server" />
</p>

<h3>Student Information</h3>
<table>
    <tr><td>Student Name:</td><td><asp:Label ID="lblSummaryName" runat="server" /></td></tr>
    <tr><td>University ID:</td><td><asp:Label ID="lblSummaryID" runat="server" /></td></tr>
    <tr><td>Email:</td><td><asp:Label ID="lblSummaryEmail" runat="server" /></td></tr>
    <tr><td>Faculty:</td><td><asp:Label ID="lblSummaryFaculty" runat="server" /></td></tr>
    <tr><td>Study Year:</td><td><asp:Label ID="lblSummaryYear" runat="server" /></td></tr>
</table>

<h3>Selected Workshops</h3>
<p><asp:Label ID="lblSummaryWorkshops" runat="server" /></p>
<p>Workshop Total: <asp:Label ID="lblSummaryWorkshopTotal" runat="server" /></p>

<h3>Additional Services</h3>
<p><asp:Label ID="lblSummaryServices" runat="server" /></p>
<p>Services Total: <asp:Label ID="lblSummaryServicesTotal" runat="server" /></p>

<h3>Payment Summary</h3>
<table>
    <tr><td>Registration Type:</td><td><asp:Label ID="lblSummaryRegistrationType" runat="server" /></td></tr>
    <tr><td>Discount:</td><td><asp:Label ID="lblSummaryDiscount" runat="server" /></td></tr>
    <tr><td><strong>Final Amount:</strong></td><td><strong><asp:Label ID="lblSummaryFinalAmount" runat="server" /></strong></td></tr>
</table>

</asp:Content>
