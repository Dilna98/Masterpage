<%@ Page Title="" Language="C#" MasterPageFile="~/Students.Master" AutoEventWireup="true" CodeBehind="StudentProfile.aspx.cs" Inherits="Masterpage.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
    DataKeyNames="ID" CssClass="table table-bordered table-striped">
    <Columns>
        <asp:BoundField DataField="ID" HeaderText="ID" />
        <asp:BoundField DataField="RegisterNo" HeaderText="RegisterNo" />
        <asp:BoundField DataField="Name" HeaderText="Name" />
        <asp:BoundField DataField="Age" HeaderText="Age" />
        <asp:BoundField DataField="Mobile" HeaderText="Mobile" />
        <asp:BoundField DataField="Class" HeaderText="Class" />
        <asp:BoundField DataField="Photo" HeaderText="Photo" />
        <asp:BoundField DataField="Email" HeaderText="Email" />

         <asp:TemplateField>
     <ItemTemplate>
         <asp:LinkButton ID="LinkButton2" runat="server" 
             CommandArgument='<%# Eval("ID") %>' OnClick="LinkButton2_Click">edit</asp:LinkButton>

     </ItemTemplate>
 </asp:TemplateField>
    </Columns>
</asp:GridView>
</asp:Content>