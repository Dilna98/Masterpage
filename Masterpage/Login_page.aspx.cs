using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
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
            string query = "select * from logintable where EMAIL='" + TextBox1.Text + "' and PASSWORD='" + TextBox2.Text + "'";
           
            DBOPERATION db = new DBOPERATION();
            SqlDataReader dr = db.exereader(query);

            if (dr.Read())
            {
                int ID = Convert.ToInt32(dr[0]);
                Session["RID"] = ID;
                string type = dr[2].ToString();
                string status = dr[4].ToString();
                if (type == "ADMIN")
                {
                    Response.Redirect("Admin_home.aspx");
                }
                //Session["RID"] = dr["RID"].ToString();
                //Response.Redirect("Admin_home.aspx");
                else if (type == "STAFF")
                {
                    Response.Redirect("Staff_home.aspx");
                }

                else
                {
                    Label1.Visible = true;
                    Label1.Text = "invalid username and password";

                }
                dr.Close();


            }
        }
    }
}