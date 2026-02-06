using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class Registration_page : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
           

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                FileUpload1.SaveAs(Server.MapPath("~/upimage/" + FileUpload1.FileName));
                Label3.Text = FileUpload1.FileName;
            }
            string query = "insert into Registration_TB (RegisterNo,Name,Age,Mobile,Class,Photo,Email,Password) VALUES( '" + TextBox1.Text + "', '" + TextBox2.Text + "','" + TextBox3.Text + "','" + TextBox4.Text + "','" + TextBox5.Text + "','" + Label3.Text + "' ,'" + TextBox7.Text + "','" + TextBox8.Text + "')";
            DBOPERATION db = new DBOPERATION();
            db.exenonquery(query);
            Response.Redirect("Login_page.aspx");
        }
    }
}