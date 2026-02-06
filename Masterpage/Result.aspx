
<%@ Page Title="Results" Language="C#" MasterPageFile="~/ADMIN.Master"
    AutoEventWireup="true" CodeBehind="Result.aspx.cs" Inherits="Masterpage.WebForm7" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>Student Results</h2>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered">
        <Columns>
            <asp:BoundField DataField="RegNo" HeaderText="Register No" />
            <asp:BoundField DataField="Name" HeaderText="Student Name" />
            <asp:BoundField DataField="Maths" HeaderText="Maths" />
            <asp:BoundField DataField="English" HeaderText="English" />
            <asp:BoundField DataField="Java" HeaderText="Java" />
            <asp:BoundField DataField="CPlusPlus" HeaderText="C++" />
            <asp:TemplateField HeaderText="Total">
                <ItemTemplate>
                    <%# Convert.ToInt32(Eval("Maths")) + Convert.ToInt32(Eval("English")) 
                        + Convert.ToInt32(Eval("Java")) + Convert.ToInt32(Eval("CPlusPlus")) %>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>

