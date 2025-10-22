<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeBehind="QuanLyDanhMuc.aspx.cs" Inherits="WedDongHo.QuanLyDanhMuc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Quản lý danh mục</title>

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .page-title {
            text-align: center;
            margin: 30px 0;
            font-weight: 700;
            color: #333;
        }

        .container-box {
            background-color: #fff;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin: 0 auto;
            width: 95%;
        }

        .form-table td {
            padding: 8px 12px;
        }

        .form-table input[type="text"] {
            width: 100%;
            border-radius: 8px;
            border: 1px solid #ced4da;
            padding: 6px 10px;
            font-size: 14px;
        }

        .form-table input[type="text"]:focus {
            border-color: #0d6efd;
            outline: none;
            box-shadow: 0 0 0 0.15rem rgba(13, 110, 253, 0.25);
        }

        .btn-custom {
            border-radius: 8px;
            padding: 8px 20px;
            font-weight: 500;
        }

        .gridview {
            width: 100%;
            border-collapse: collapse;
        }

        .gridview thead th {
            background-color: #343a40 !important;
            color: #fff !important;
            text-align: center;
            padding: 10px;
        }

        .gridview td {
            text-align: center;
            vertical-align: middle;
            padding: 8px;
        }

        .gridview tr:hover {
            background-color: #f1f1f1;
            transition: 0.2s;
        }

        .btn-edit {
            background-color: #0d6efd;
            color: #fff !important;
            border: none;
            border-radius: 6px;
            padding: 5px 10px;
        }

        .btn-delete {
            background-color: #dc3545;
            color: #fff !important;
            border: none;
            border-radius: 6px;
            padding: 5px 10px;
        }

        .btn-cancel {
            background-color: #6c757d;
            color: #fff !important;
            border: none;
            border-radius: 6px;
            padding: 5px 10px;
        }

        .gridview a {
            text-decoration: none;
        }

        .alert-label {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-weight: 600;
            color: #dc3545;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
        <h1 class="page-title">Quản lý danh mục</h1>

        <div class="container-box">
            <!-- Bảng dữ liệu -->
            <asp:SqlDataSource ID="sqlDsDanhMuc" runat="server"
                ConnectionString="<%$ ConnectionStrings:Shop %>"
                DeleteCommand="DELETE FROM [DanhMuc] WHERE [MaDanhMuc] = @MaDanhMuc"
                InsertCommand="INSERT INTO [DanhMuc] ([MaDanhMuc], [TenDanhMuc]) VALUES (@MaDanhMuc, @TenDanhMuc)"
                SelectCommand="SELECT * FROM [DanhMuc]"
                UpdateCommand="UPDATE [DanhMuc] SET [TenDanhMuc] = @TenDanhMuc WHERE [MaDanhMuc] = @MaDanhMuc">
                <DeleteParameters>
                    <asp:Parameter Name="MaDanhMuc" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="MaDanhMuc" Type="String" />
                    <asp:Parameter Name="TenDanhMuc" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="TenDanhMuc" Type="String" />
                    <asp:Parameter Name="MaDanhMuc" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

            <asp:GridView ID="gvDanhMuc" runat="server"
                AllowPaging="True" AutoGenerateColumns="False"
                DataKeyNames="MaDanhMuc" DataSourceID="sqlDsDanhMuc"
                CssClass="table table-bordered table-hover gridview"
                PagerStyle-CssClass="pagination justify-content-center"
                PageSize="5">
                <Columns>
                    <asp:BoundField DataField="MaDanhMuc" HeaderText="Mã danh mục" ReadOnly="True" SortExpression="MaDanhMuc" />
                    <asp:BoundField DataField="TenDanhMuc" HeaderText="Tên danh mục" SortExpression="TenDanhMuc" />
                    <asp:CommandField
                        CancelText="<span class='btn btn-cancel btn-sm'>Hủy</span>"
                        DeleteText="<span class='btn btn-delete btn-sm'>Xóa</span>"
                        EditText="<span class='btn btn-edit btn-sm'>Sửa</span>"
                        UpdateText="<span class='btn btn-primary btn-sm'>Lưu</span>"
                        ShowDeleteButton="True" ShowEditButton="True" />
                </Columns>
            </asp:GridView>

            <!-- Form nhập liệu -->
            <div class="mt-4">
                <table class="form-table w-50 mx-auto">
                    <tr>
                        <td><strong>Mã danh mục</strong></td>
                        <td>
                            <asp:TextBox ID="txtMaDanhMuc" runat="server" OnTextChanged="txtMaDanhMuc_TextChanged"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td><strong>Tên danh mục</strong></td>
                        <td>
                            <asp:TextBox ID="txtTenDanhMuc" runat="server" OnTextChanged="txtTenDanhMuc_TextChanged"></asp:TextBox>
                        </td>
                    </tr>
                </table>

                <div class="text-center mt-3">
                    <asp:Button ID="btnThem" runat="server" CssClass="btn btn-success btn-custom" OnClick="btnThem_Click" Text="Thêm" />
                </div>

                <asp:Label ID="lblThongBao" runat="server" CssClass="alert-label"></asp:Label>
            </div>
        </div>
    </form>
</asp:Content>
