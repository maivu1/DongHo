<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeBehind="QuanLyTaiKhoan.aspx.cs" Inherits="WedDongHo.QuanLyTaiKhoan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Quản lý tài khoản</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f6f9; }
        h1 { text-align: center; color: #333; margin-top: 30px; font-size: 28px; font-weight: 600; }
        form { width: 95%; max-width: 1300px; margin: 40px auto; background: #fff; padding: 30px 40px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .gridview-container { margin-top: 20px; overflow-x: auto; }
        .gridview-container table { border-collapse: collapse; width: 100%; font-size: 15px; table-layout: fixed; }
        .gridview-container th { background-color: #0078D7; color: white; padding: 12px 8px; text-align: center; border: 1px solid #ddd; font-weight: 600; }
        .gridview-container td { padding: 10px 8px; text-align: center; border: 1px solid #ddd; word-wrap: break-word; }
        .gridview-container tr:nth-child(even) { background-color: #f9f9f9; }
        .gridview-container tr:hover { background-color: #eef5ff; transition: 0.2s; }
        .gridview-container a { background-color: #0078D7; color: white; padding: 6px 10px; text-decoration: none; border-radius: 6px; font-size: 14px; transition: 0.2s; margin: 2px; display: inline-block; }
        .gridview-container a:hover { background-color: #005fa3; }
        .gridview-container a[title="Xóa"] { background-color: #e74c3c; }
        .gridview-container a[title="Xóa"]:hover { background-color: #c0392b; }
        .gridview-container a[title="Sửa"] { background-color: #f1c40f; color: black; }
        .gridview-container a[title="Sửa"]:hover { background-color: #d4ac0d; }
        .gridview-container input[type="text"] { width: 95%; padding: 5px; border: 1px solid #ccc; border-radius: 4px; outline: none; font-size: 14px; }
        .gridview-container input[type="text"]:focus { border-color: #0078D7; box-shadow: 0 0 3px rgba(0,120,215,0.3); }
        .gridview-container .PagerStyle td { padding: 10px; text-align: center; }
        .gridview-container td a, .gridview-container span { margin: 0 3px; padding: 6px 10px; border-radius: 6px; }
        .gridview-container td a { background-color: #0078D7; color: white; text-decoration: none; }
        .gridview-container td a:hover { background-color: #005fa3; }
        .gridview-container span { background-color: #005fa3; color: white; font-weight: bold; }
        .footer-note { text-align: center; margin-top: 15px; color: #888; font-size: 13px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h1>Quản lý tài khoản</h1>
    <form id="form1" runat="server">
        <div class="gridview-container">
            <asp:SqlDataSource ID="sqlDsTaikhoan" runat="server"
                ConnectionString="<%$ ConnectionStrings:Shop %>"
                DeleteCommand="DELETE FROM [TaiKhoan] WHERE [TaiKhoan] = @TaiKhoan"
                InsertCommand="INSERT INTO [TaiKhoan] ([TaiKhoan],[MatKhau],[Email],[DiaChi],[SoDT],[Loai]) VALUES (@TaiKhoan,@MatKhau,@Email,@DiaChi,@SoDT,@Loai)"
                SelectCommand="SELECT * FROM [TaiKhoan]"
                UpdateCommand="UPDATE [TaiKhoan] SET [MatKhau]=@MatKhau,[Email]=@Email,[DiaChi]=@DiaChi,[SoDT]=@SoDT,[Loai]=@Loai WHERE [TaiKhoan]=@TaiKhoan">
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

            <asp:GridView ID="gvTaiKhoan" runat="server" AllowPaging="True" AllowSorting="True"
                AutoGenerateColumns="False" DataKeyNames="TaiKhoan" DataSourceID="sqlDsTaikhoan"
                PageSize="5" CssClass="table table-striped"
                OnRowDeleting="gvTaiKhoan_RowDeleting"
                OnDataBound="gvTaiKhoan_DataBound">
                <Columns>
                    <asp:BoundField DataField="TaiKhoan" HeaderText="Tài Khoản" ReadOnly="True" SortExpression="TaiKhoan" />
                    <asp:BoundField DataField="MatKhau" HeaderText="Mật Khẩu" SortExpression="MatKhau" />
                    <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                    <asp:BoundField DataField="DiaChi" HeaderText="Địa Chỉ" SortExpression="DiaChi" />
                    <asp:BoundField DataField="SoDT" HeaderText="Số ĐT" SortExpression="SoDT" />
                    <asp:BoundField DataField="Loai" HeaderText="Loại" SortExpression="Loai" />
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" EditText="Sửa" DeleteText="Xóa" UpdateText="Cập nhật" CancelText="Bỏ qua" />
                </Columns>
            </asp:GridView>
        </div>

        <div class="footer-note">
            Tổng số tài khoản: <asp:Label ID="lblCount" runat="server" Text=""></asp:Label>
        </div>
    </form>
</asp:Content>
