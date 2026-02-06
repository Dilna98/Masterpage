<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration_page.aspx.cs" Inherits="Masterpage.Registration_page" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
        <meta name="description" content="" />
        <meta name="author" content="" />
        <title>Register - SB Admin</title>
        <link href="css/styles.css" rel="stylesheet" />
        <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
    </head>
    <body class="bg-primary">
        <div id="layoutAuthentication">
            <div id="layoutAuthentication_content">
                <main>
                    <div class="container">
                        <div class="row justify-content-center">
                            <div class="col-lg-7">
                                <div class="card shadow-lg border-0 rounded-lg mt-5">
                                    <div class="card-header"><h3 class="text-center font-weight-light my-4">Create Account</h3
                                        <a href="Registration_page.aspx"></a></div>
                                    <div class="card-body">
                                        

                                        <form runat="server">
  <div class="row g-3">

    <!-- Register No -->
    <div class="col-md-6">
      <div class="form-floating">
        <asp:TextBox ID="TextBox1" runat="server" ClientIDMode="Static"
          CssClass="form-control" placeholder=" " />
        <label for="TextBox1">Register No</label>
      </div>
    </div>

    <!-- Name -->
    <div class="col-md-6">
      <div class="form-floating">
        <asp:TextBox ID="TextBox2" runat="server" ClientIDMode="Static"
          CssClass="form-control" placeholder=" " />
        <label for="TextBox2">Name</label>
      </div>
    </div>

    <!-- Age -->
    <div class="col-md-6">
      <div class="form-floating">
        <asp:TextBox ID="TextBox3" runat="server" ClientIDMode="Static"
          CssClass="form-control" placeholder=" " TextMode="Number" />
        <label for="TextBox3">Age</label>
      </div>
    </div>

   <div class="col-md-6">
      <div class="form-floating">
        <asp:TextBox ID="TextBox4" runat="server" ClientIDMode="Static"
          CssClass="form-control" placeholder=" " TextMode="Phone" />
        <label for="TextBox4">Mobile</label>
      </div>
    </div>

    <!-- Class -->
    <div class="col-md-6">
      <div class="form-floating">
        <asp:TextBox ID="TextBox5" runat="server" ClientIDMode="Static"
          CssClass="form-control" placeholder=" " />
        <label for="TextBox5">Class</label>
      </div>
    </div>

    <!-- Photo (File Upload) -->
   <div class="col-md-6"> <div class="form-floating">
       <asp:FileUpload ID="FileUpload1" runat="server" ClientIDMode="Static" CssClass="form-control" />
       <asp:Label ID="Label3" runat="server" ></asp:Label>
        </div> 
      </div>
      

    <!-- Email -->
    <div class="col-md-6">
      <div class="form-floating">
        <asp:TextBox ID="TextBox7" runat="server" ClientIDMode="Static"
          CssClass="form-control" placeholder=" " TextMode="Email" />
        <label for="TextBox7">Email</label>
      </div>
    </div>

    <!-- Password -->
    <div class="col-md-6">
      <div class="form-floating">
        <asp:TextBox ID="TextBox8" runat="server" ClientIDMode="Static"
          CssClass="form-control" placeholder=" " TextMode="Password" />
        <label for="TextBox8">Password</label>
      </div>
    </div>

  </div>

  <!-- Submit Button -->
  <div class="mt-3 text-end">
    <asp:Button ID="btnSubmit" runat="server" Text="Submit"
      CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
  </div>
</form>







                                            <%--</div>
                                            <div class="mt-4 mb-0">
                                                <div class="d-grid">
                                                    <asp:Button ID="Button2" runat="server" Text="SUBMIT" class="btn btn-primary btn-block" OnClick="Button2_Click" />
                                                    </div>
                                            </div>
                                        </form>--%>
                                    </div>
                                    <div class="card-footer text-center py-3">
                                        <div >
                                           
                                            </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
            <div id="layoutAuthentication_footer">
                <footer class="py-4 bg-light mt-auto">
                    <div class="container-fluid px-4">
                        <div class="d-flex align-items-center justify-content-between small">
                            <div class="text-muted">Copyright &copy; Your Website 2023</div>
                            <div>
                                
                                <a href="#">Privacy Policy</a>
                                &middot;
                                <a href="#">Terms &amp; Conditions</a>
                            </div>
                        </div>
                    </div>
                </footer>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
        <script src="js/scripts.js"></script>
    </body>
</html>
