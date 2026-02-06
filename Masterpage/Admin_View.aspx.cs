using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        DBOPERATION db = new DBOPERATION();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }
        private void BindGrid()
        {
            string sql = "SELECT * FROM registration_tb"; // use your actual table name
            DataTable dt = db.exetable(sql);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }
}