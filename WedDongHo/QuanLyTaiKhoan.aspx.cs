using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WedDongHo
{
    public partial class QuanLyTaiKhoan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblCount.Text = GetTaiKhoanCount().ToString();
            }
        }

        // Hàm lấy tổng số tài khoản
        private int GetTaiKhoanCount()
        {
            int count = 0;
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Shop"].ConnectionString))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM TaiKhoan", con);
                count = (int)cmd.ExecuteScalar();
            }
            return count;
        }

        // Sự kiện RowDeleting: kiểm tra hóa đơn trước khi xóa
        protected void gvTaiKhoan_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string taiKhoan = gvTaiKhoan.DataKeys[e.RowIndex].Value.ToString();
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Shop"].ConnectionString))
            {
                con.Open();
                SqlCommand cmdCheck = new SqlCommand("SELECT COUNT(*) FROM HoaDon WHERE TaiKhoan=@TaiKhoan", con);
                cmdCheck.Parameters.AddWithValue("@TaiKhoan", taiKhoan);
                int count = (int)cmdCheck.ExecuteScalar();

                if (count > 0)
                {
                    e.Cancel = true;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        "alert('Tài khoản này đang có đơn hàng, không thể xóa!');", true);
                }
            }
        }

        // Cập nhật tổng số tài khoản sau khi GridView được bind
        protected void gvTaiKhoan_DataBound(object sender, EventArgs e)
        {
            lblCount.Text = GetTaiKhoanCount().ToString();
        }
    }
}
