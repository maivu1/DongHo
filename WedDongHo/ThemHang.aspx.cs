using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WedDongHo
{
    public partial class ThemHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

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

            // Câu lệnh SQL chèn bao gồm số lượng
            sqldsHang.InsertCommand = string.Format("INSERT INTO Hang (MaHang, TenHang, GiaHang, MoTa, SoLuong, Anh, MaDanhMuc, ThoiGianNhap) VALUES ('{0}', N'{1}', '{2}', N'{3}', {4}, '{0}.jpg', '{5}', '{6}')",
                txtMaHang.Text,
                txtTenHang.Text,
                txtGiaHang.Text,
                txtMoTa.Text,
                soLuong,  // Thêm số lượng vào câu lệnh
                ddlDanhMuc.SelectedValue,
                DateTime.Now.ToString("yyyy/MM/dd"));

            try
            {
                if (fileImage.HasFile)
                {
                    try
                    {
                        fileImage.SaveAs(Server.MapPath("~/public/images/") + txtMaHang.Text + ".jpg");
                    }
                    catch (Exception ex)
                    {
                        lblThongBao.Text = "Không thể upload file " + ex.Message;
                        return;
                    }
                }

                // Thực hiện chèn dữ liệu vào cơ sở dữ liệu
                sqldsHang.Insert();
                lblThongBao.Text = "Thêm mới thành công";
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
