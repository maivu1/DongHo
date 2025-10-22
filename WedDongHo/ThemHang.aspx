<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeBehind="ThemHang.aspx.cs" Inherits="WedDongHo.ThemHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Thêm mới hàng</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f6f9;
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin: 30px 0 25px;
            font-weight: 600;
        }

        .form-container {
            max-width: 750px;
            background-color: #fff;
            margin: 0 auto;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-spacing: 10px;
        }

        td {
            padding: 8px 5px;
            vertical-align: top;
        }

        td:first-child {
            width: 180px;
            font-weight: 600;
            color: #34495e;
        }

        input[type="text"], textarea, select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
        }

        input[type="text"]:focus, textarea:focus, select:focus {
            border-color: #007bff;
            box-shadow: 0 0 4px rgba(0,123,255,0.4);
            outline: none;
        }

        textarea {
            min-height: 80px;
        }

        .file-upload {
            border: 1px dashed #007bff;
            padding: 12px;
            border-radius: 8px;
            background: #f8faff;
        }

        .file-upload:hover {
            background: #eef6ff;
        }

        .btn-container {
            text-align: center;
            margin-top: 25px;
        }

        .btn {
            display: inline-block;
            padding: 10px 22px;
            margin: 0 8px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
        }

        #btnCapNhat {
            background-color: #007bff;
            color: #fff;
        }

        #btnCapNhat:hover {
            background-color: #0056b3;
        }

        #btnHuyBo {
            background-color: #6c757d;
            color: #fff;
        }

        #btnHuyBo:hover {
            background-color: #5a6268;
        }

        .error-message {
            color: red;
            font-size: 13px;
        }

        /* Thông báo */
        #lblThongBao {
            display: block;
            text-align: center;
            margin-bottom: 15px;
            font-weight: 600;
            font-size: 15px;
            padding: 10px;
            border-radius: 6px;
        }

        .success-message {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .error-box {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
        <asp:SqlDataSource ID="sqldsHang" runat="server" ConnectionString="<%$ ConnectionStrings:Shop %>" SelectCommand="select * from Hang"></asp:SqlDataSource>
        <asp:SqlDataSource ID="sqldsDanhMuc" runat="server" ConnectionString="<%$ ConnectionStrings:Shop %>" SelectCommand="SELECT * FROM [DanhMuc]"></asp:SqlDataSource>

        <h1>Thêm mới hàng</h1>

        <div class="form-container">
            <asp:Label ID="lblThongBao" runat="server" Text=""></asp:Label>

            <table>
                <tr>
                    <td>Mã hàng</td>
                    <td>
                        <asp:TextBox ID="txtMaHang" runat="server" Text='' />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtMaHang" ErrorMessage="Vui lòng nhập mã hàng" ForeColor="Red" CssClass="error-message"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Tên hàng</td>
                    <td>
                        <asp:TextBox ID="txtTenHang" runat="server" Text='' />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtTenHang" ErrorMessage="Vui lòng nhập tên hàng" ForeColor="Red" CssClass="error-message"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Giá hàng</td>
                    <td>
                        <asp:TextBox ID="txtGiaHang" runat="server" Text='' />
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtGiaHang" Display="Dynamic" ErrorMessage="Giá hàng không đúng định dạng" ForeColor="Red" ValidationExpression="^\d{4,}$" CssClass="error-message"></asp:RegularExpressionValidator>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtGiaHang" Display="Dynamic" ErrorMessage="Vui lòng nhập giá hàng" ForeColor="Red" CssClass="error-message"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Mô tả</td>
                    <td>
                        <asp:TextBox ID="txtMoTa" runat="server" Text='' TextMode="MultiLine" />
                    </td>
                </tr>
                <tr>
                    <td>Số lượng</td>
                    <td>
                        <asp:TextBox ID="txtSoLuong" runat="server" Text='' />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtSoLuong" ErrorMessage="Vui lòng nhập số lượng" ForeColor="Red" CssClass="error-message"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtSoLuong" ErrorMessage="Số lượng phải là số nguyên" ValidationExpression="^\d+$" ForeColor="Red" CssClass="error-message"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>Ảnh</td>
                    <td class="file-upload">
                        <asp:FileUpload ID="fileImage" runat="server" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="fileImage" ErrorMessage="Vui lòng upload ảnh minh họa" ForeColor="Red" CssClass="error-message"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Danh mục</td>
                    <td>
                        <asp:DropDownList ID="ddlDanhMuc" runat="server" DataSourceID="sqldsDanhMuc" DataTextField="TenDanhMuc" DataValueField="MaDanhMuc"></asp:DropDownList>
                    </td>
                </tr>
            </table>

            <div class="btn-container">
                <asp:Button ID="btnCapNhat" runat="server" Text="Cập nhật" CssClass="btn" OnClick="btnCapNhat_Click" />
            <asp:Button ID="btnHuyBo" 
            runat="server" 
            CssClass="btn btn-danger" 
            Text="Hủy bỏ" 
            OnClick="btnHuyBo_Click" 
            CausesValidation="False" />            </div>
        </div>
    </form>

    <script>
        // Hiển thị thông báo tự động đổi màu theo nội dung
        window.onload = function () {
            var lbl = document.getElementById('<%= lblThongBao.ClientID %>');
            if (lbl && lbl.innerText.trim() !== "") {
                if (lbl.innerText.toLowerCase().includes("thành công")) {
                    lbl.classList.add("success-message");
                } else {
                    lbl.classList.add("error-box");
                }
            }
        };
    </script>
</asp:Content>
