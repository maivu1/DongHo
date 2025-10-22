<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeBehind="CapNhatThongTinCaNhan.aspx.cs" Inherits="WedDongHo.CapNhatThongTinCaNhan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Cập nhật thông tin cá nhân</title>

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .container-box {
            max-width: 650px;
            margin: 40px auto;
            background-color: #fff;
            padding: 35px 45px;
            border-radius: 18px;
            box-shadow: 0 5px 18px rgba(0, 0, 0, 0.1);
        }

        .form-label {
            font-weight: 600;
            color: #333;
        }

        .form-control {
            border-radius: 8px;
            padding: 8px 12px;
        }

        h1 {
            text-align: center;
            font-weight: 700;
            color: #333;
            margin-bottom: 25px;
        }

        .btn {
            border-radius: 10px;
            font-weight: 500;
            padding: 8px 20px;
        }

        .btn-primary {
            background-color: #0d6efd;
            border: none;
        }

        .btn-primary:hover {
            background-color: #0b5ed7;
        }

        .btn-secondary {
            background-color: #6c757d;
            border: none;
        }

        .btn-secondary:hover {
            background-color: #5c636a;
        }

        .text-danger {
            font-size: 13px;
            margin-left: 6px;
        }

        .message {
            text-align: center;
            font-weight: 600;
            color: #dc3545;
            margin-top: 15px;
        }

        .readonly-label {
            font-weight: 500;
            color: #555;
            padding-top: 6px;
        }
    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
        <div class="container-box">
            <h1>Thông tin cá nhân</h1>

            <asp:SqlDataSource ID="sqlDsThongTinCaNhan" runat="server"
                ConnectionString="<%$ ConnectionStrings:Shop %>"
                DeleteCommand="DELETE FROM [TaiKhoan] WHERE [TaiKhoan] = @TaiKhoan"
                InsertCommand="INSERT INTO [TaiKhoan] ([TaiKhoan], [MatKhau], [Email], [DiaChi], [SoDT], [Loai]) VALUES (@TaiKhoan, @MatKhau, @Email, @DiaChi, @SoDT, @Loai)"
                SelectCommand="SELECT * FROM [TaiKhoan]"
                UpdateCommand="UPDATE [TaiKhoan] SET [MatKhau] = @MatKhau, [Email] = @Email, [DiaChi] = @DiaChi, [SoDT] = @SoDT, [Loai] = @Loai WHERE [TaiKhoan] = @TaiKhoan">
                <DeleteParameters>
                    <asp:Parameter Name="TaiKhoan" Type="String" />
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
                    <asp:Parameter Name="MatKhau" Type="String" />
                    <asp:Parameter Name="Email" Type="String" />
                    <asp:Parameter Name="DiaChi" Type="String" />
                    <asp:Parameter Name="SoDT" Type="String" />
                    <asp:Parameter Name="Loai" Type="String" />
                    <asp:Parameter Name="TaiKhoan" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

            <div class="mb-3">
                <label class="form-label">Tài khoản</label>
                <asp:Label ID="lblTaiKhoan" runat="server" CssClass="readonly-label"></asp:Label>
            </div>

            <div class="mb-3">
                <label class="form-label">Mật khẩu</label>
                <asp:TextBox ID="txtMatKhau1" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMatKhau1" runat="server" ControlToValidate="txtMatKhau1"
                    ErrorMessage="Chưa nhập" Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
            </div>

            <div class="mb-3">
                <label class="form-label">Nhập lại mật khẩu</label>
                <asp:TextBox ID="txtMatKhau2" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMatKhau2" runat="server" ControlToValidate="txtMatKhau2"
                    ErrorMessage="Chưa nhập" Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvMatKhau" runat="server" ControlToCompare="txtMatKhau1"
                    ControlToValidate="txtMatKhau2" ErrorMessage="Mật khẩu chưa khớp!" Display="Dynamic"
                    CssClass="text-danger"></asp:CompareValidator>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Chưa nhập" Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Email không hợp lệ!" Display="Dynamic"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    CssClass="text-danger"></asp:RegularExpressionValidator>
            </div>

            <div class="mb-3">
                <label class="form-label">Địa chỉ</label>
                <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDiaChi" runat="server" ControlToValidate="txtDiaChi"
                    ErrorMessage="Chưa nhập" Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
            </div>

            <div class="mb-3">
                <label class="form-label">Số điện thoại</label>
                <asp:TextBox ID="txtSoDienThoai" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvSoDienThoai" runat="server" ControlToValidate="txtSoDienThoai"
                    ErrorMessage="Chưa nhập" Display="Dynamic" CssClass="text-danger"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revSoDienThoai" runat="server" ControlToValidate="txtSoDienThoai"
                    ErrorMessage="Điện thoại không hợp lệ!" ValidationExpression="^0\d{9,10}$"
                    Display="Dynamic" CssClass="text-danger"></asp:RegularExpressionValidator>
            </div>

            <div class="mb-3">
                <label class="form-label">Loại tài khoản</label>
                <asp:Label ID="lblLoai" runat="server" CssClass="readonly-label"></asp:Label>
            </div>

            <div class="text-center mt-4">
                <asp:Button ID="btnCapNhat" runat="server" CssClass="btn btn-primary me-3" Text="Cập nhật" OnClick="btnCapNhat_Click" />
                <asp:Button ID="btnHuy" runat="server" CssClass="btn btn-secondary" Text="Hủy" OnClientClick="window.history.back(); return false;" />
            </div>

            <asp:Label ID="lblThongBao" runat="server" CssClass="message"></asp:Label>
        </div>
    </form>
</asp:Content>
