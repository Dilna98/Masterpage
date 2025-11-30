using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class WebForm4 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid();
            }

        }
        public void grid()
        {
            DBOPERATION dbo = new DBOPERATION();
            string query1 = "select * from COMPLAINTTABLE";
            DataTable dt = dbo.exetable(query1);
            GridView1.DataSource = dt;
            GridView1.DataBind();


        }

        

        protected void Button1_Click(object sender, EventArgs e)
        {
            string query = "INSERT INTO COMPLAINTTABLE (COMPLAINT,DATE) VALUES('" + TextBox1.Text + "','" + Calendar1.SelectedDate.ToString("yyyy-MM-dd") + "')";
            DBOPERATION db = new DBOPERATION();
            db.exenonquery(query);
            grid();
            //Response.Redirect("Staff_home.aspx");
        }
    }
}