using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Security.Principal;
using System.Web;
using System.Web.Services.Description;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class Login_page : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Label1.Visible = false;
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
           

            string username = TextBox1.Text;
            string password = TextBox2.Text;
            DBOPERATION db = new DBOPERATION();
            string adminQuery = "SELECT * FROM Admin_TB WHERE username='" + username + "' AND password='" + password + "'";
            DataTable dtAdmin = db.exetable(adminQuery);

            if (dtAdmin.Rows.Count > 0)
            {
                
                string type = dtAdmin.Rows[0][2].ToString();

                Session["AID"] = username;
                Session["AdminType"] = type;
                Response.Redirect("Admin_home.aspx");
            }
            else
            {
                
                string studentQuery = "SELECT * FROM Registration_TB WHERE Email='" + username + "' AND password='" + password + "'";
                DataTable dtStudent = db.exetable(studentQuery);

                if (dtStudent.Rows.Count > 0)
                {
                    string type = dtStudent.Rows[0][2].ToString();
                    Session["ID"] = username;
                    Session["StudentType"] = type;
                    Response.Redirect("Student_home.aspx");
                }
                else
                {
                    
                    Label1.Visible = true;
                    Label1.Text = "Invalid username and password";
                }
            }

        }

        protected void TextBox2_TextChanged(object sender, EventArgs e)
        {

        }
    }
}
