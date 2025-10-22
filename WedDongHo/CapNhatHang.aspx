<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeBehind="CapNhatHang.aspx.cs" Inherits="WedDongHo.CapNhatHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Cập nhật hàng</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f5f6fa;
        }

        .form-container {
            max-width: 600px;
            margin: 40px auto;
            padding: 30px;
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
            font-weight: 600;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 10px 15px;
        }

        td:first-child {
            width: 200px;
            font-weight: bold;
            color: #34495e;
            vertical-align: top;
        }

        td:last-child {
            text-align: left;
        }

        input[type="text"], textarea, select {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            transition: 0.3s;
        }

        input[type="text"]:focus, textarea:focus, select:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 6px rgba(52, 152, 219, 0.3);
        }

        .button-container {
            text-align: center;
            margin-top: 25px;
        }

        .btn {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 8px;
            cursor: pointer;
            margin: 0 8px;
            font-size: 15px;
            transition: background-color 0.3s ease;
        }

        .btn:hover {
            background-color: #2980b9;
        }

        .btn-cancel {
            background-color: #e74c3c;
        }

        .btn-cancel:hover {
            background-color: #c0392b;
        }

        .validator {
            color: red;
            font-size: 13px;
            display: block;
            margin-top: 4px;
        }

        #lblThongBao {
            display: block;
            text-align: center;
            font-weight: bold;
            color: #27ae60;
            margin-bottom: 10px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
        <div class="form-container">
            <h1>Cập nhật hàng</h1>

            <asp:Label ID="lblThongBao" runat="server" Text=""></asp:Label>

            <asp:SqlDataSource ID="sqldsChiTietHang" runat="server" 
                ConnectionString="<%$ ConnectionStrings:Shop %>" 
                SelectCommand="SELECT * FROM [Hang] WHERE ([MaHang] = @MaHang)">
                <SelectParameters>
                    <asp:QueryStringParameter Name="MaHang" QueryStringField="maHang" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="sqldsDanhMuc" runat="server" 
                ConnectionString="<%$ ConnectionStrings:Shop %>" 
                SelectCommand="SELECT * FROM [DanhMuc]">
            </asp:SqlDataSource>

            <table>
                <tr>
                    <td>Mã hàng</td>
                    <td><asp:Label ID="lblMaHang" runat="server" Text="" /></td>
                </tr>

                <tr>
                    <td>Tên hàng</td>
                    <td>
                        <asp:TextBox ID="txtTenHang" runat="server" Text='' />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                            ControlToValidate="txtTenHang" ErrorMessage="Vui lòng nhập tên hàng"
                            ForeColor="Red" CssClass="validator"></asp:RequiredFieldValidator>
                    </td>
                </tr>

                <tr>
                    <td>Giá hàng</td>
                    <td>
                        <asp:TextBox ID="txtGiaHang" runat="server" Text='' />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                            ControlToValidate="txtGiaHang" Display="Dynamic"
                            ErrorMessage="Vui lòng nhập giá hàng" ForeColor="Red" CssClass="validator"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                            ControlToValidate="txtGiaHang" Display="Dynamic"
                            ErrorMessage="Giá hàng không đúng định dạng" ForeColor="Red"
                            ValidationExpression="^\d{4,}$" CssClass="validator"></asp:RegularExpressionValidator>
                    </td>
                </tr>

                <tr>
                    <td>Mô tả</td>
                    <td>
                        <asp:TextBox ID="txtMoTa" runat="server" Text='' TextMode="MultiLine" Rows="4" />
                    </td>
                </tr>

                <tr>
                    <td>Số lượng</td>
                    <td>
                        <asp:TextBox ID="txtSoLuong" runat="server" Text='' />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                            ControlToValidate="txtSoLuong" ErrorMessage="Vui lòng nhập số lượng"
                            ForeColor="Red" CssClass="validator"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                            ControlToValidate="txtSoLuong" ErrorMessage="Số lượng phải là số nguyên"
                            ValidationExpression="^\d+$" ForeColor="Red" CssClass="validator"></asp:RegularExpressionValidator>
                    </td>
                </tr>

                <tr>
                    <td>Ảnh</td>
                    <td><asp:FileUpload ID="fileImage" runat="server" /></td>
                </tr>

                <tr>
                    <td>Danh mục</td>
                    <td>
                        <asp:DropDownList ID="ddlDanhMuc" runat="server"
                            DataSourceID="sqldsDanhMuc" DataTextField="TenDanhMuc"
                            DataValueField="MaDanhMuc" />
                    </td>
                </tr>
            </table>

            <div class="button-container">
                <asp:Button ID="btnCapNhat" runat="server" Text="Cập nhật" CssClass="btn" OnClick="btnCapNhat_Click" />
                <asp:Button ID="btnHuyBo" runat="server" Text="Hủy bỏ" CssClass="btn btn-cancel" OnClick="btnHuyBo_Click" />
            </div>
        </div>
    </form>
</asp:Content>
