<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Students.Master" AutoEventWireup="true" CodeBehind="ViewStudyMaterial.aspx.cs" Inherits="Masterpage.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="MaterialID"
    CssClass="table table-bordered table-striped">

    <Columns>
        <asp:BoundField DataField="filename" HeaderText="Study Material" />
    </Columns>
</asp:GridView>


</asp:Content>--%>
<%@ Page Title="" Language="C#" MasterPageFile="~/Students.Master"
    AutoEventWireup="true"
    CodeBehind="ViewStudyMaterial.aspx.cs"
    Inherits="Masterpage.WebForm10" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:GridView ID="GridView1" runat="server"
        AutoGenerateColumns="False"
        DataKeyNames="MaterialID"
        CssClass="table table-bordered table-striped">

        <Columns>
            <asp:BoundField DataField="filename" HeaderText="Study Material" />
        </Columns>

    </asp:GridView>

</asp:Content>
