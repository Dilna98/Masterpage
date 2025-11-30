using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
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
            string query = "insert into registrationtable (FNAME,LNAME,EMAIL,PASSWORD,CPASSWORD,TYPE,STATUS) VALUES('" + TextBox1.Text + "','"+TextBox2.Text+"','" + TextBox3.Text +"','" +TextBox4.Text +"','"+TextBox5.Text+"','ADMIN','PENDING')";
            string query1 = "insert into logintable  values( (select max(RID) from registrationtable),'ADMIN','" + TextBox3.Text + "' , '"+TextBox4.Text+"')";
            DBOPERATION db = new DBOPERATION();
            db.exenonquery(query);
            db.exenonquery(query1);
            Response.Redirect("Login_page.aspx");

        }
    }
}