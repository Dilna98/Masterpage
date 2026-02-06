using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=Exam_DB;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                FileUpload1.SaveAs(Server.MapPath("~/upimage/" + FileUpload1.FileName));
                Label3.Text = FileUpload1.FileName;
                SqlCommand cmd = new SqlCommand("INSERT INTO StudyMaterial_TB (Filename) VALUES ( '"+FileUpload1.FileName+"')", con);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();


            }
            else
            {
                Label3.Text = "no file uploaded";
            }
        }
    }
}