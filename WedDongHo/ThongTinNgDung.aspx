<%@ Page Title="Chỉnh sửa thông tin cá nhân" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="ThongTinNgDung.aspx.cs" Inherits="WedDongHo.SuaThongTinNguoiDung" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Chỉnh Sửa Thông Tin Cá Nhân</title>
    <!-- Thêm Bootstrap CSS nếu master page chưa có -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .form-container {
            max-width: 600px;
            margin: 30px auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            background-color: #f8f9fa;
        }
        .form-title {
            text-align: center;
            margin-bottom: 20px;
        }
        .btn-update {
            width: 100%;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <h2 class="form-title">Chỉnh Sửa Thông Tin Cá Nhân</h2>
        <asp:Label ID="labThongBao" runat="server" ForeColor="Red" CssClass="mb-3 d-block"></asp:Label>

        <div class="mb-3">
            <label for="txtTaiKhoan" class="form-label">Tài khoản:</label>
            <asp:TextBox ID="txtTaiKhoan" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="mb-3">
            <label for="txtMatKhau" class="form-label">Mật khẩu:</label>
            <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
        </div>

        <div class="mb-3">
            <label for="txtEmail" class="form-label">Email:</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="mb-3">
            <label for="txtSoDT" class="form-label">Số điện thoại:</label>
            <asp:TextBox ID="txtSoDT" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="mb-3">
            <label for="txtDiaChi" class="form-label">Địa chỉ:</label>
            <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="mb-4">
            <label for="TextLoại" class="form-label">Loại:</label>
            <asp:TextBox ID="TextLoại" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>

        <div class="d-flex justify-content-between mt-4">
    <asp:Button ID="btnCapNhat" runat="server" Text="Cập Nhật" CssClass="btn btn-primary" OnClick="btnCapNhat_Click" />

    <asp:Button ID="btnHuyBo" runat="server" Text="Hủy bỏ" CssClass="btn btn-secondary"
        OnClientClick="return confirm('Bạn có chắc muốn hủy bỏ?');" 
        OnClick="btnHuyBo_Click" />
</div>
    </div>
</asp:Content>
