using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Masterpage
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=Exam_DB;Integrated Security=True");


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string query = "select * from registration_tb";
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlStudent.DataSource = dt;
                ddlStudent.DataTextField = "name";
                ddlStudent.DataValueField = "id";
                ddlStudent.DataBind();

            }
        }


        protected void ddlStudent_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlStudent.SelectedIndex > 0)
            {
                txtRegNo.Text = ddlStudent.SelectedValue;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string query = "insert into marks_tb (id,maths,english,java,cplusplus) VALUES("+ddlStudent.SelectedValue +",'" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','" + TextBox5.Text + "')";
            DBOPERATION db = new DBOPERATION();
            db.exenonquery(query);
            
            

        }
    }
}
