<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="Masterpage.Index" %>

<%--<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <asp:Label ID="Label1" runat="server" Text="INDEX"></asp:Label>
            <br />
            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
            <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" />
        </div>
       
    </form>
</body>
</html>--%>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Welcome | Tuition Center</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: linear-gradient(to right, #6a11cb, #2575fc);
            height: 100vh;
        }
        .btn-custom {
            width: 200px;
            font-size: 18px;
            font-weight: bold;
        }
        .heading {
            color: #fff;
            font-size: 42px;
            font-weight: bold;
            text-shadow: 2px 2px 5px #000;
        }
        .card-transparent {
            background: rgba(255, 255, 255, 0.85);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="d-flex justify-content-center align-items-center h-100">
            <div class="card card-transparent p-4 shadow-lg">
                <div class="text-center mb-4">
                    <div class="heading">Tuition Center</div>
                </div>
                <div class="d-grid gap-3">
                    <asp:Button ID="btnLogin" runat="server"
                        Text="Login"
                        CssClass="btn btn-primary btn-custom"
                        OnClick="btnLogin_Click" />

                    <asp:Button ID="btnRegister" runat="server"
                        Text="Register"
                        CssClass="btn btn-success btn-custom"
                        OnClick="btnRegister_Click" />
                </div>
            </div>
        </div>
    </form>

    <!-- Optional JavaScript; choose one of the two! -->
    <!-- Option 1: Bootstrap Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
