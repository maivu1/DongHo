<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeBehind="QuanLyHoaDon.aspx.cs" Inherits="WedDongHo.QuanLyHoaDon" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Quản lý hóa đơn</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }

        .page-title {
            text-align: center;
            margin: 30px 0;
            font-weight: 700;
            color: #333;
        }

        .table-container {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            padding: 25px;
            margin: 0 auto;
            width: 95%;
        }

        .gridview thead th {
            background-color: #343a40 !important;
            color: white !important;
            text-align: center;
        }

        .gridview td {
            text-align: center;
            vertical-align: middle;
        }

        .gridview tr:hover {
            background-color: #f1f1f1;
            transition: 0.2s;
        }

        .btn {
            border-radius: 8px !important;
            padding: 6px 12px !important;
        }

        .gridview .btn-edit {
            background-color: #0d6efd;
            color: #fff;
        }

        .gridview .btn-delete {
            background-color: #dc3545;
            color: #fff;
        }

        .gridview .btn-update {
            background-color: #198754;
            color: #fff;
        }

        .gridview .btn-cancel {
            background-color: #6c757d;
            color: #fff;
        }

        .pagination {
            justify-content: center;
            margin-top: 15px;
        }

        .pagination a, .pagination span {
            margin: 0 5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
        <h1 class="page-title">Quản lý hóa đơn</h1>

        <div class="table-container">
            <asp:SqlDataSource ID="sqldsHoaDon" runat="server"
                ConnectionString="<%$ ConnectionStrings:Shop %>"
                DeleteCommand="DELETE FROM [HoaDon] WHERE [MaHoaDon] = @MaHoaDon"
                InsertCommand="INSERT INTO [HoaDon] ([MaHang], [TaiKhoan], [SoLuong], [NgayMua]) VALUES (@MaHang, @TaiKhoan, @SoLuong, @NgayMua)"
                SelectCommand="SELECT * FROM [HoaDon]"
                UpdateCommand="UPDATE [HoaDon] SET [MaHang] = @MaHang, [TaiKhoan] = @TaiKhoan, [SoLuong] = @SoLuong, [NgayMua] = @NgayMua WHERE [MaHoaDon] = @MaHoaDon">
                <DeleteParameters>
                    <asp:Parameter Name="MaHoaDon" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="MaHang" Type="String" />
                    <asp:Parameter Name="TaiKhoan" Type="String" />
                    <asp:Parameter Name="SoLuong" Type="Int32" />
                    <asp:Parameter DbType="Date" Name="NgayMua" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="MaHang" Type="String" />
                    <asp:Parameter Name="TaiKhoan" Type="String" />
                    <asp:Parameter Name="SoLuong" Type="Int32" />
                    <asp:Parameter DbType="Date" Name="NgayMua" />
                    <asp:Parameter Name="MaHoaDon" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>

            <asp:GridView ID="GridView1" runat="server"
                AllowPaging="True" AllowSorting="True"
                AutoGenerateColumns="False"
                DataKeyNames="MaHoaDon"
                DataSourceID="sqldsHoaDon"
                CssClass="table table-bordered table-hover align-middle gridview"
                PagerStyle-CssClass="pagination"
                PageSize="5">
                <Columns>
                    <asp:BoundField DataField="MaHoaDon" HeaderText="Mã hóa đơn" InsertVisible="False" ReadOnly="True" SortExpression="MaHoaDon" />
                    <asp:BoundField DataField="MaHang" HeaderText="Mã hàng" SortExpression="MaHang" />
                    <asp:BoundField DataField="TaiKhoan" HeaderText="Tài khoản" SortExpression="TaiKhoan" />
                    <asp:BoundField DataField="SoLuong" HeaderText="Số lượng" SortExpression="SoLuong" />
                    <asp:BoundField DataField="NgayMua" HeaderText="Ngày mua" SortExpression="NgayMua" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:CommandField 
                        CancelText="<span class='btn btn-cancel btn-sm'>Hủy</span>"
                        DeleteText="<span class='btn btn-delete btn-sm'>Xóa</span>"
                        EditText="<span class='btn btn-edit btn-sm'>Sửa</span>"
                        UpdateText="<span class='btn btn-update btn-sm'>Lưu</span>"
                        ShowDeleteButton="True" ShowEditButton="True" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</asp:Content>
