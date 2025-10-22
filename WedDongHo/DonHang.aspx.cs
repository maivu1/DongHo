using System;
using System.Data.SqlClient;
using System.Configuration;

namespace WedDongHo
{
    public partial class DonHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["NguoiDung"] == null)
                {
                    Response.Redirect("DangNhap.aspx"); // Redirect to login page if not logged in
                }
                else
                {
                    LoadDonHang();
                }
            }
        }

        private void LoadDonHang()
        {
            string taiKhoan = ((NguoiDung)Session["NguoiDung"]).TaiKhoan;
            int tongTien = 0;
            string tenNguoiDung = "";
            string soDienThoai = "";
            string diaChi = "";

            // Truy vấn để lấy tổng tiền và thông tin người dùng
            string query = "SELECT SUM(h.GiaHang * hd.SoLuong) AS TongTien, tk.TaiKhoan, tk.SoDT, tk.DiaChi " +
                           "FROM HoaDon hd JOIN Hang h ON hd.MaHang = h.MaHang " +
                           "JOIN TaiKhoan tk ON hd.TaiKhoan = tk.TaiKhoan " +
                           "WHERE hd.TaiKhoan = @TaiKhoan GROUP BY tk.TaiKhoan, tk.SoDT, tk.DiaChi";
            string connectionString = ConfigurationManager.ConnectionStrings["Shop"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@TaiKhoan", taiKhoan);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            // Lấy tổng tiền, tên người dùng, số điện thoại và địa chỉ
                            if (!reader.IsDBNull(0))
                                tongTien = reader.GetInt32(0);
                            if (!reader.IsDBNull(1))
                                tenNguoiDung = reader.GetString(1); // Lấy tên người dùng
                            if (!reader.IsDBNull(2))
                                soDienThoai = reader.GetString(2); // Lấy số điện thoại
                            if (!reader.IsDBNull(3))
                                diaChi = reader.GetString(3); // Lấy địa chỉ
                        }
                    }
                }
            }

            // Hiển thị tổng tiền
            labTongTien.Text = "Tổng tiền: " + tongTien.ToString("N0") + " VND";

            // Hiển thị thông tin người dùng theo định dạng "Tên, SĐT, Địa chỉ"
            labDiaChi.Text = "Thông tin: " + tenNguoiDung + ", " + soDienThoai + ", " + diaChi;

            // Gán dữ liệu cho GridView
            gvDonHang.DataSourceID = "sqldsDonHang";
            sqldsDonHang.SelectParameters.Clear();
            sqldsDonHang.SelectParameters.Add("TaiKhoan", taiKhoan);
            gvDonHang.DataBind(); // Bind dữ liệu vào GridView
        }


    }
}
