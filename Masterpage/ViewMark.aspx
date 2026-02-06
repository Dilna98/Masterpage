<%@ Page Title="" Language="C#" MasterPageFile="~/Students.Master" AutoEventWireup="true" CodeBehind="ViewMark.aspx.cs" Inherits="Masterpage.WebForm9" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

         <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
    DataKeyNames="ID" CssClass="table table-bordered table-striped">
    <Columns>
      
 <asp:BoundField DataField="Maths" HeaderText="Maths" />
        <asp:BoundField DataField="English" HeaderText="English" />
        <asp:BoundField DataField="Java" HeaderText="Java" />
        <asp:BoundField DataField="CPlusPlus" HeaderText="C++" />
        <asp:BoundField DataField="Total" HeaderText="Total" />        
    </Columns>
</asp:GridView>
</asp:Content>
