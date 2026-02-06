<%@ Page Title="" Language="C#" MasterPageFile="~/ADMIN.Master" AutoEventWireup="true" CodeBehind="Add_studymaterial.aspx.cs" Inherits="Masterpage.WebForm6" %>
<%--<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>--%>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 class="mb-4">Upload Study Material</h2>

    <!-- File Upload -->
     <div class="col-md-6"> <div class="form-floating">
     <asp:FileUpload ID="FileUpload1" runat="server" ClientIDMode="Static" CssClass="form-control" />
     <asp:Label ID="Label3" runat="server" ></asp:Label>
      </div> 
    </div>

    <div class="mb-3">
        <asp:Button ID="btnUpload" runat="server" Text="Upload" CssClass="btn btn-primary" OnClick="btnUpload_Click" />
    </div>

    <hr />

    <h3>Uploaded Materials</h3>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered">
        <Columns>
            <asp:BoundField DataField="id" HeaderText="ID" />
            <asp:BoundField DataField="title" HeaderText="Title" />
            <asp:BoundField DataField="filename" HeaderText="File Name" />
            <asp:HyperLinkField DataNavigateUrlFields="filepath" Text="Download" DataNavigateUrlFormatString="~/Uploads/{0}" />
        </Columns>
    </asp:GridView>
</asp:Content>
