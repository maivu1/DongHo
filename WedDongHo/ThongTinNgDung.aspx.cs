using System;
using System.Data.SqlClient;
using System.Configuration;

namespace WedDongHo
{
    public partial class SuaThongTinNguoiDung : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["NguoiDung"] == null)
                {
                    Response.Redirect("DangNhap.aspx"); // Chuyển hướng về trang đăng nhập nếu chưa đăng nhập
                }
                else
                {
                    LoadUserInfo();
                }
            }
        }

        private void LoadUserInfo()
        {
            // Lấy thông tin người dùng từ session
            var nguoiDung = (NguoiDung)Session["NguoiDung"];
            string taiKhoan = nguoiDung.TaiKhoan;

            // Kết nối đến cơ sở dữ liệu và lấy thông tin người dùng
            string connectionString = ConfigurationManager.ConnectionStrings["Shop"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT MatKhau, Email, SoDT, DiaChi, Loai FROM TaiKhoan WHERE TaiKhoan = @TaiKhoan";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@TaiKhoan", taiKhoan);
                    conn.Open();

                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        txtTaiKhoan.Text = taiKhoan;
                        txtMatKhau.Text = reader["MatKhau"].ToString();
                        txtEmail.Text = reader["Email"].ToString();
                        txtSoDT.Text = reader["SoDT"].ToString();
                        txtDiaChi.Text = reader["DiaChi"].ToString();
                        TextLoại.Text = reader["Loai"].ToString();
                    }
                }
            }
        }

        protected void btnHuyBo_Click(object sender, EventArgs e)
        {
            Response.Redirect("index.aspx"); // Thay "TrangChu.aspx" bằng trang bạn muốn

            
        }

        protected void btnCapNhat_Click(object sender, EventArgs e)
        {
            try
            {
                string taiKhoan = txtTaiKhoan.Text.Trim();
                string matKhau = txtMatKhau.Text.Trim();
                string email = txtEmail.Text.Trim();
                string soDT = txtSoDT.Text.Trim();
                string diaChi = txtDiaChi.Text.Trim();

                string connectionString = ConfigurationManager.ConnectionStrings["Shop"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query;
                    SqlCommand cmd = new SqlCommand();
                    cmd.Connection = conn;

                    if (!string.IsNullOrEmpty(matKhau))
                    {
                        // Cập nhật tất cả thông tin, bao gồm mật khẩu
                        query = "UPDATE TaiKhoan SET MatKhau = @MatKhau, Email = @Email, SoDT = @SoDT, DiaChi = @DiaChi WHERE TaiKhoan = @TaiKhoan";
                        cmd.CommandText = query;
                        cmd.Parameters.AddWithValue("@MatKhau", matKhau);
                    }
                    else
                    {
                        // Cập nhật các thông tin khác, bỏ qua mật khẩu
                        query = "UPDATE TaiKhoan SET Email = @Email, SoDT = @SoDT, DiaChi = @DiaChi WHERE TaiKhoan = @TaiKhoan";
                        cmd.CommandText = query;
                    }

                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@SoDT", soDT);
                    cmd.Parameters.AddWithValue("@DiaChi", diaChi);
                    cmd.Parameters.AddWithValue("@TaiKhoan", taiKhoan);

                    conn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    if (rowsAffected > 0)
                    {
                        labThongBao.ForeColor = System.Drawing.Color.Green;
                        labThongBao.Text = "Cập nhật thông tin thành công!";
                    }
                    else
                    {
                        labThongBao.ForeColor = System.Drawing.Color.Red;
                        labThongBao.Text = "Có lỗi xảy ra, không thể cập nhật thông tin.";
                    }
                }
            }
            catch (Exception ex)
            {
                labThongBao.ForeColor = System.Drawing.Color.Red;
                labThongBao.Text = "Có lỗi xảy ra: " + ex.Message;
            }
        }

    }
}
