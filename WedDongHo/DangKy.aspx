<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="DangKy.aspx.cs" Inherits="WedDongHo.DangKy" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Đăng ký</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9fafc;
        }

        .register-container {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 40px 50px;
            max-width: 900px;
            margin: 40px auto;
        }

        .register-container h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 15px 10px;
        }

        td {
            vertical-align: middle;
            font-size: 15px;
            color: #333;
        }

        input[type=text],
        input[type=password] {
            width: 95%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
            transition: 0.3s;
            font-size: 14px;
        }

        input[type=text]:focus,
        input[type=password]:focus {
            border-color: #0078d7;
            box-shadow: 0 0 5px rgba(0,120,215,0.3);
        }

        .btn-dangky {
            background-color: #0078d7;
            color: white;
            border: none;
            border-radius: 6px;
            padding: 10px 25px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }

        .btn-dangky:hover {
            background-color: #005fa3;
        }

        .validator {
            font-size: 13px;
            color: red;
        }

        a {
            color: #0078d7;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <asp:SqlDataSource ID="SqlDsDangKy" runat="server"
        ConnectionString="<%$ ConnectionStrings:Shop %>"
        DeleteCommand="DELETE FROM [TaiKhoan] WHERE [TaiKhoan] = @MaTaiKhoan"
        InsertCommand="INSERT INTO [TaiKhoan] ([TaiKhoan],[MatKhau],[Email],[DiaChi],[SoDT],[Loai]) VALUES (@TaiKhoan,@MatKhau,@Email,@DiaChi,@SoDT,@Loai)"
        SelectCommand="SELECT * FROM [TaiKhoan]"
        UpdateCommand="UPDATE [TaiKhoan] SET [TaiKhoan]=@TaiKhoan,[MatKhau]=@MatKhau,[Email]=@Email,[DiaChi]=@DiaChi,[SoDT]=@SoDT,[Loai]=@Loai WHERE [MaTaiKhoan]=@MaTaiKhoan">
        <DeleteParameters>
            <asp:Parameter Name="MaTaiKhoan" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TaiKhoan" Type="String" />
            <asp:Parameter Name="MatKhau" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="DiaChi" Type="String" />
            <asp:Parameter Name="SoDT" Type="String" />
            <asp:Parameter Name="Loai" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TaiKhoan" Type="String" />
            <asp:Parameter Name="MatKhau" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="DiaChi" Type="String" />
            <asp:Parameter Name="SoDT" Type="String" />
            <asp:Parameter Name="Loai" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <div class="register-container">
        <h2>Đăng ký tài khoản</h2>

        <table>
            <tr>
                <td><b>Họ:</b></td>
                <td>
                    <asp:TextBox ID="txtHo" runat="server"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="redHo" runat="server" ControlToValidate="txtHo" CssClass="validator" ErrorMessage="Họ không được trống"></asp:RequiredFieldValidator>
                </td>

                <td><b>Số điện thoại:</b></td>
                <td>
                    <asp:TextBox ID="txtSoDT" runat="server"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="reqSoDT" runat="server" ControlToValidate="txtSoDT" CssClass="validator" ErrorMessage="SĐT không được để trống"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="regDienThoai" runat="server" ControlToValidate="txtSoDT" CssClass="validator" ValidationExpression="^0[0-9]{9,10}$" ErrorMessage="SĐT không đúng định dạng"></asp:RegularExpressionValidator>
                </td>
            </tr>

            <tr>
                <td><b>Tên:</b></td>
                <td>
                    <asp:TextBox ID="txtTen" runat="server"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="reqTenDK" runat="server" ControlToValidate="txtTen" CssClass="validator" ErrorMessage="Tên không được trống"></asp:RequiredFieldValidator>
                </td>

                <td><b>Địa chỉ:</b></td>
                <td>
                    <asp:TextBox ID="txtDiaChi" runat="server"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="reqDiaChi" runat="server" ControlToValidate="txtDiaChi" CssClass="validator" ErrorMessage="Địa chỉ không được bỏ trống"></asp:RequiredFieldValidator>
                </td>
            </tr>

            <tr>
                <td><b>Tên tài khoản:</b></td>
                <td>
                    <asp:TextBox ID="txtTenTaiKhoanDK" runat="server"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="redTenTaiKhoan" runat="server" ControlToValidate="txtTenTaiKhoanDK" CssClass="validator" ErrorMessage="Tên tài khoản không được trống"></asp:RequiredFieldValidator>
                </td>

                <td><b>Email:</b></td>
                <td>
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" CssClass="validator" ErrorMessage="Email không được bỏ trống"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" CssClass="validator" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Email không đúng định dạng"></asp:RegularExpressionValidator>
                </td>
            </tr>

            <tr>
                <td><b>Mật khẩu:</b></td>
                <td>
                    <asp:TextBox ID="txtMatKhauDK" runat="server" TextMode="Password"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="reqMatKhau" runat="server" ControlToValidate="txtMatKhauDK" CssClass="validator" ErrorMessage="Mật khẩu không được bỏ trống"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="regMatKhau" runat="server" ControlToValidate="txtMatKhauDK" CssClass="validator" ValidationExpression="^[A-Za-z0-9]{3,}$" ErrorMessage="Mật khẩu từ 3 ký tự trở lên"></asp:RegularExpressionValidator>
                </td>

                <td colspan="2" style="text-align:center;">
                    <em>Nếu bạn đã có tài khoản, vui lòng <a href="DangNhap.aspx"><b>Đăng nhập</b></a></em>
                </td>
            </tr>

            <tr>
                <td><b>Nhập lại mật khẩu:</b></td>
                <td>
                    <asp:TextBox ID="txtNhapLaiMatKhau" runat="server" TextMode="Password"></asp:TextBox>
                    <br /><asp:RequiredFieldValidator ID="reqNhapLaiMatKhau" runat="server" ControlToValidate="txtNhapLaiMatKhau" CssClass="validator" ErrorMessage="Yêu cầu nhập lại mật khẩu"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cmpMatKhau" runat="server" ControlToValidate="txtNhapLaiMatKhau" ControlToCompare="txtMatKhauDK" CssClass="validator" ErrorMessage="Mật khẩu nhập lại không khớp"></asp:CompareValidator>
                </td>

                <td colspan="2" style="text-align:center;">
                    <asp:Button ID="btnDangKy" runat="server" CssClass="btn-dangky" Text="Đăng ký" OnClick="btnDangKy_Click" />
                    <br /><br />
                    <asp:Label ID="lblThongBao" runat="server" ForeColor="Red"></asp:Label>
                </td>
            </tr>
        </table>
    </div>
</asp:Content>
