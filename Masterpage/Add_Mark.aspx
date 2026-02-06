<%@ Page Title="Add Marks" Language="C#" MasterPageFile="~/ADMIN.Master"
    AutoEventWireup="true" CodeBehind="Add_Mark.aspx.cs"
    Inherits="Masterpage.WebForm5" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h2 class="mb-4">Add Marks</h2>

    <div class="row g-3">

        <!-- Student Name -->
        <div class="col-md-6">
            <div class="form-floating">
                <asp:DropDownList ID="ddlStudent" runat="server"
                    CssClass="form-select"
                    AutoPostBack="true"
                    OnSelectedIndexChanged="ddlStudent_SelectedIndexChanged">
                </asp:DropDownList>
                <label for="ddlStudent">Student Name</label>
            </div>
        </div>

        <!-- Hidden Register Number -->
        <asp:TextBox ID="txtRegNo" runat="server" Visible="false"></asp:TextBox>

        <!-- Maths -->
        <div class="col-md-6">
            <div class="form-floating">
                <asp:TextBox ID="TextBox1" runat="server"
                    CssClass="form-control" placeholder=" " />
                <label for="TextBox1">Maths</label>
            </div>
        </div>

        <!-- English -->
        <div class="col-md-6">
            <div class="form-floating">
                <asp:TextBox ID="TextBox2" runat="server"
                    CssClass="form-control" placeholder=" " />
                <label for="TextBox2">English</label>
            </div>
        </div>

        <!-- Java -->
        <div class="col-md-6">
            <div class="form-floating">
                <asp:TextBox ID="TextBox3" runat="server"
                    CssClass="form-control" TextMode="Number" placeholder=" " />
                <label for="TextBox3">Java</label>
            </div>
        </div>

        <!-- C++ -->
        <div class="col-md-6">
            <div class="form-floating">
                <asp:TextBox ID="TextBox5" runat="server"
                    CssClass="form-control" placeholder=" " />
                <label for="TextBox5">C++</label>
            </div>
        </div>

    </div>

    <!-- Submit Button -->
    <div class="mt-4 text-end">
        <asp:Button ID="btnSubmit" runat="server" Text="Submit"
            CssClass="btn btn-primary"
            OnClick="btnSubmit_Click" />
    </div>

    

</asp:Content>
