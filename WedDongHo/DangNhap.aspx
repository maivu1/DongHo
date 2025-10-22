<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="DangNhap.aspx.cs" Inherits="WedDongHo.DangNhap" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Đăng nhập</title>
    <style>
        body {
            background: #f2f3f8;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .login-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 90vh;
        }

        .login-card {
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.2);
            display: flex;
            overflow: hidden;
            width: auto;
            max-width: 95%;
            transition: 0.3s;
        }

        .login-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
        }

        /* Sửa lại phần hình ảnh */
        .login-image {
            display: flex;
            justify-content: center;
            align-items: center;
            background: #fafafa;
            padding: 10px;
        }

        .login-image img {
            display: block;
            max-width: 100%;
            height: auto;
            border-radius: 10px;
        }

        .login-form {
            flex: 1;
            padding: 45px;
            min-width: 350px;
        }

        .login-form h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            letter-spacing: 1px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 6px;
        }

        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
        }

        .form-group input:focus {
            border-color: #0078d7;
            outline: none;
            box-shadow: 0 0 4px rgba(0, 120, 215, 0.4);
        }

        .login-btn {
            width: 100%;
            padding: 12px;
            background: #0078d7;
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: #005fa3;
        }

        .login-footer {
            text-align: center;
            margin-top: 20px;
        }

        .login-footer a {
            color: #0078d7;
            text-decoration: none;
            font-weight: 500;
        }

        .login-footer a:hover {
            text-decoration: underline;
        }

        .error-text {
            color: red;
            font-style: italic;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="login-container">
        <div class="login-card">

            <!-- ✅ Dùng <img> thay vì background -->
            <div class="login-image">
                <img src="public/images/anhDNN.jpg" alt="Banner đăng nhập" />
            </div>

            <div class="login-form">
                <h2>ĐĂNG NHẬP</h2>

                <asp:Panel ID="pnlDangNhap" runat="server" DefaultButton="btnDangNhap">
                    <asp:SqlDataSource ID="sqlDsDN" runat="server"
                        ConnectionString="<%$ ConnectionStrings:Shop %>"
                        SelectCommand="SELECT [TaiKhoan], [MatKhau], [Loai] FROM [TaiKhoan] WHERE (([TaiKhoan] = @TaiKhoan) AND ([MatKhau] = @MatKhau))">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="txtTenTKDN" Name="TaiKhoan" PropertyName="Text" Type="String" />
                            <asp:ControlParameter ControlID="txtMatKhauDN" Name="MatKhau" PropertyName="Text" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>

                    <div class="form-group">
                        <label for="txtTenTKDN">Tên tài khoản</label>
                        <asp:TextBox ID="txtTenTKDN" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="reqTenDN" runat="server"
                            ControlToValidate="txtTenTKDN"
                            ForeColor="Red"
                            CssClass="error-text"
                            ErrorMessage="Tên đăng nhập không được bỏ trống" />
                    </div>

                    <div class="form-group">
                        <label for="txtMatKhauDN">Mật khẩu</label>
                        <asp:TextBox ID="txtMatKhauDN" runat="server" TextMode="Password" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="reqMatKhauDN" runat="server"
                            ControlToValidate="txtMatKhauDN"
                            ForeColor="Red"
                            CssClass="error-text"
                            ErrorMessage="Mật khẩu không được trống" />
                    </div>

                    <asp:Button ID="btnDangNhap" runat="server"
                        Text="Đăng Nhập"
                        CssClass="login-btn"
                        OnClick="btnDangNhap_Click" />

                    <br />
                    <asp:Label ID="lblThongBao" runat="server"
                        CssClass="error-text"
                        Text=""></asp:Label>

                    <div class="login-footer">
                        <p>Bạn chưa có tài khoản? <a href="DangKy.aspx">Đăng ký ngay</a></p>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
