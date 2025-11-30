<%@ Page Title="" Language="C#" MasterPageFile="~/Staff.Master" AutoEventWireup="true" CodeBehind="Staff_complaint.aspx.cs" Inherits="Masterpage.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <form id="form1" runat="server">

    <!DOCTYPE html>

<html>
<head>
    <title></title>
</head>
<body>
    <asp:Label ID="Label1" runat="server" Text="Write the Complaint"></asp:Label>
    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
    <asp:Calendar ID="Calendar1" runat="server"></asp:Calendar>
    <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" />


    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
        <Columns>
            <asp:BoundField DataField="CID" HeaderText="CID" />
            <asp:BoundField DataField="COMPLAINT" HeaderText="COMPLAINT" />
            <asp:BoundField DataField="DATE" HeaderText="DATE" />
        </Columns>
    </asp:GridView>


    </body>
    </html>




    




    </form>




    




</asp:Content>
