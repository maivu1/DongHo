using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace WedDongHo
{
    public partial class GioHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Cart aCart;
            if (Session["Cart"] == null)
            {
                aCart = new Cart();
            }
            else
            {
                aCart = (Cart)Session["Cart"];
            }

            if (!IsPostBack)
            {
                // Kiểm tra thông báo từ chuỗi truy vấn
                if (Request.QueryString["message"] != null)
                {
                    labThongBao.Text = Request.QueryString["message"];
                }

                BindGrid(aCart);
            }
        }


        public void BindGrid(Cart aCart)
        {
            gvGioHang.DataSource = aCart.Items;
            gvGioHang.DataBind();
            labTongTien.Text = aCart.TongTien.ToString("N0");
        }

        protected void gvGioHang_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Lấy giá và số lượng từ dòng hiện tại
                decimal gia = Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "Gia"));
                int soLuong = Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "SoLuong"));

                // Tính thành tiền
                decimal thanhTien = gia * soLuong;

                // Cập nhật Label thành tiền
                Label labThanhTien = (Label)e.Row.FindControl("labThanhTien");
                labThanhTien.Text = string.Format("{0:N0} VNĐ", thanhTien);
            }
        }

        protected void txtSoLuong_TextChanged(object sender, EventArgs e)
        {
            TextBox txtSoLuong = (TextBox)sender;
            GridViewRow row = (GridViewRow)txtSoLuong.NamingContainer;

            // Lấy giá từ DataKeys
            decimal gia = Convert.ToDecimal(gvGioHang.DataKeys[row.RowIndex].Values["Gia"]);
            int soLuong = Convert.ToInt32(txtSoLuong.Text);

            // Cập nhật thành tiền
            decimal thanhTien = gia * soLuong;
            Label labThanhTien = (Label)row.FindControl("labThanhTien");
            labThanhTien.Text = string.Format("{0:N0} VNĐ", thanhTien);

            // Cập nhật giỏ hàng trong Session
            Cart aCart = (Cart)Session["Cart"];
            string maHang = gvGioHang.DataKeys[row.RowIndex].Values["MaHang"].ToString();
            int rowID = aCart.getIndex(maHang);
            aCart.UpdateItem(rowID, soLuong);
            Session["Cart"] = aCart;
            labTongTien.Text = aCart.TongTien.ToString("N0");
        }


        protected void butXoaGioHang_Click(object sender, EventArgs e)
        {
            Session.Remove("Cart");
            labTongTien.Text = "";
            Response.Redirect("index.aspx");
        }

        protected void butTiepTuc_Click(object sender, EventArgs e)
        {
            Response.Redirect("index.aspx");
        }

        protected void butMua_Click(object sender, EventArgs e)
        {
            if (Session["NguoiDung"] == null)
            {
                labThongBao.Text = "Bạn cần phải đăng nhập khi mua hàng";
                return;
            }
            if (Session["Cart"] == null || ((Cart)Session["Cart"]).Items.Count == 0)
            {
                labThongBao.Text = "Vui lòng thêm sản phẩm vào giỏ hàng";
                return;
            }

            Cart cart = (Cart)Session["Cart"];

            foreach (Hang item in cart.Items)
            {
                // Kiểm tra số lượng
                if (item.SoLuong < 1 || item.SoLuong > 100)
                {
                    labThongBao.Text = "Số lượng sản phẩm " + item.TenHang + " không được bé hơn 1 và lớn hơn 100!";
                    return;
                }

                // Kiểm tra số lượng trong kho
                int soLuongTrongKho = 0;

                // Lấy số lượng sản phẩm từ CSDL
                string query = "SELECT SoLuong FROM Hang WHERE MaHang = @MaHang";
                string connectionString = ConfigurationManager.ConnectionStrings["Shop"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@MaHang", item.MaHang);
                        conn.Open();
                        soLuongTrongKho = (int)cmd.ExecuteScalar();
                        conn.Close();
                    }
                }

                // Kiểm tra xem số lượng có đủ không
                if (soLuongTrongKho < item.SoLuong)
                {
                    labThongBao.Text = "Số lượng sản phẩm " + item.TenHang + " trong kho không đủ!";
                    return;
                }

                // Thêm vào bảng hóa đơn
                sqldsHoaDon.InsertParameters["MaHang"].DefaultValue = item.MaHang;
                sqldsHoaDon.InsertParameters["SoLuong"].DefaultValue = item.SoLuong.ToString();
                sqldsHoaDon.InsertParameters["TaiKhoan"].DefaultValue = ((NguoiDung)Session["NguoiDung"]).TaiKhoan;
                sqldsHoaDon.InsertParameters["NgayMua"].DefaultValue = DateTime.Now.ToString("yyyy/MM/dd");

                try
                {
                    sqldsHoaDon.Insert();

                    // Cập nhật số lượng trong kho
                    string updateQuery = "UPDATE Hang SET SoLuong = SoLuong - @SoLuong WHERE MaHang = @MaHang";
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        using (SqlCommand cmd = new SqlCommand(updateQuery, conn))
                        {
                            cmd.Parameters.AddWithValue("@SoLuong", item.SoLuong);
                            cmd.Parameters.AddWithValue("@MaHang", item.MaHang);
                            conn.Open();
                            cmd.ExecuteNonQuery();
                            conn.Close();
                        }
                    }
                }
                catch (Exception ex)
                {
                    labThongBao.Text = "Có lỗi xảy ra: " + ex.Message;
                    return;
                }
            }

            // Xóa giỏ hàng khỏi session
            Session.Remove("Cart");

            // Chuyển hướng về trang giỏ hàng (hoặc trang khác) sau khi mua thành công
            Response.Redirect("GioHang.aspx?message=Mua thành công!!!");
        }

    }
}
