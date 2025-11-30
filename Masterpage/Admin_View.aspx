<%@ Page Title="" Language="C#" MasterPageFile="~/ADMIN.Master" AutoEventWireup="true" CodeBehind="Admin_View.aspx.cs" Inherits="Masterpage.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!DOCTYPE html>

<html>
<head>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="RID">
                <Columns>
                    <asp:BoundField DataField="RID" HeaderText="ID" />
                    <asp:BoundField DataField="FNAME" HeaderText="FNAME" />
                    <asp:BoundField DataField="LNAME" HeaderText="LNAME" />
                    <asp:BoundField DataField="EMAIL" HeaderText="EMAIL" />
                    <asp:BoundField DataField="PASSWORD" HeaderText="PASSWORD" />
                    <asp:BoundField DataField="CPASSWORD" HeaderText="CPASSWORD" />
                    <asp:BoundField DataField="TYPE" HeaderText="TYPE" />
                    <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                    <asp:TemplateField HeaderText="APPROVE">
                        <ItemTemplate>
                            <asp:LinkButton ID="LinkButton1" runat="server" 
                                CommandArgument='<%# Eval("RID") %>' 
                                OnClick="LinkButton1_Click">APPROVE</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
</asp:Content>
