using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WedDongHo
{
    public partial class CapNhatHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            LoadHang();
        }

        public void LoadHang()
        {
            if (!IsPostBack)
            {
                DataSourceSelectArguments args = new DataSourceSelectArguments();
                DataView view = (DataView)sqldsChiTietHang.Select(args);
                DataTable dt = view.ToTable();
                lblMaHang.Text = dt.Rows[0]["MaHang"].ToString();
                txtGiaHang.Text = dt.Rows[0]["GiaHang"].ToString();
                txtMoTa.Text = dt.Rows[0]["MoTa"].ToString();
                txtTenHang.Text = dt.Rows[0]["TenHang"].ToString();
                txtSoLuong.Text = dt.Rows[0]["SoLuong"].ToString(); // Thêm dòng này để hiển thị số lượng hiện tại
                string maDanhMuc = dt.Rows[0]["MaDanhMuc"].ToString();
            }
        }

        protected void btnCapNhat_Click(object sender, EventArgs e)
        {
            // Lấy số lượng từ TextBox
            int soLuong;
            if (!int.TryParse(txtSoLuong.Text, out soLuong))
            {
                lblThongBao.Text = "Số lượng không hợp lệ. Vui lòng nhập một số nguyên.";
                return;
            }

            // Câu lệnh SQL cập nhật bao gồm số lượng
            sqldsChiTietHang.UpdateCommand = string.Format("UPDATE Hang SET TenHang = N'{0}', GiaHang = {1}, MoTa = N'{2}', SoLuong = {3}, MaDanhMuc = '{4}' WHERE MaHang = '{5}'",
                txtTenHang.Text,
                txtGiaHang.Text,
                txtMoTa.Text,
                soLuong,  // Thêm số lượng vào câu lệnh
                ddlDanhMuc.SelectedValue,
                lblMaHang.Text);

            try
            {
                if (fileImage.HasFile)
                {
                    try
                    {
                        fileImage.SaveAs(Server.MapPath("~/public/images/") + lblMaHang.Text + ".jpg");
                    }
                    catch (Exception ex)
                    {
                        lblThongBao.Text = "Không thể upload file " + ex.Message;
                        return;
                    }
                }

                // Thực hiện cập nhật dữ liệu vào cơ sở dữ liệu
                sqldsChiTietHang.Update();
                lblThongBao.Text = "Cập nhật thành công";
            }
            catch (Exception ex)
            {
                lblThongBao.Text = "Có lỗi xảy ra!!! Vui lòng kiểm tra lại!!!" + ex.Message;
            }
        }

        protected void btnHuyBo_Click(object sender, EventArgs e)
        {
            Response.Redirect("QuanLyHang.aspx");
        }
    }
}
