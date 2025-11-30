using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.Services.Description;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class WebForm2 : System.Web.UI.Page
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
            string query1 = "select * from REGISTRATIONTABLE";
            DataTable dt = dbo.exetable(query1);
            GridView1.DataSource = dt;
            GridView1.DataBind();


        }
        
        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            int rid = Convert.ToInt32((sender as LinkButton).CommandArgument);
            string query = "update REGISTRATIONTABLE set STATUS ='APPROVED' WHERE RID= "+ rid;
            
            DBOPERATION db = new DBOPERATION();
            db.exenonquery(query);

            grid();

        }
    }
}