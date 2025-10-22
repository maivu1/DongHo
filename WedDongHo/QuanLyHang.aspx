<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMasterPage.master" AutoEventWireup="true" CodeBehind="QuanLyHang.aspx.cs" Inherits="WedDongHo.QuanLyHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Quản lý hàng</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fb;
        }

        h1 {
            text-align: center;
            margin: 30px 0;
            color: #2c3e50;
            font-weight: 600;
        }

        .manager-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: white;
            border-radius: 10px;
            padding: 15px 25px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            margin-bottom: 25px;
        }

        .mh-left, .mh-right {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .ddl {
            padding: 8px 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            background-color: #fff;
            transition: all 0.3s;
        }

        .ddl:hover {
            border-color: #007bff;
        }

        .btn {
            background-color: #007bff;
            color: white;
            padding: 8px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: background-color 0.3s;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        #txtSearchBox {
            padding: 7px 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            transition: all 0.3s;
        }

        #txtSearchBox:focus {
            border-color: #007bff;
            outline: none;
        }

        /* GridView */
        .gridview-container {
            background: white;
            padding: 15px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .table-header th {
            background-color: #007bff !important;
            color: white !important;
            text-align: center;
            padding: 12px;
        }

        .text-center {
            text-align: center;
        }

        .gridview-container tr:nth-child(even) {
            background-color: #f2f6fc;
        }

        .gridview-container tr:hover {
            background-color: #e9f1ff;
        }

        .gridview-container td, .gridview-container th {
            padding: 10px;
            vertical-align: middle;
        }

        a, a:visited {
            color: #007bff;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .aspNet-GridView-Pager {
            margin-top: 10px;
            text-align: right;
            font-size: 14px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
        <div class="quanLyHang">
            <asp:SqlDataSource ID="sqldsDanhMuc" runat="server" ConnectionString="<%$ ConnectionStrings:Shop %>" SelectCommand="SELECT * FROM [DanhMuc]"></asp:SqlDataSource>
            <asp:SqlDataSource ID="sqldsHang" runat="server"
                ConnectionString="<%$ ConnectionStrings:Shop %>"
                DeleteCommand="DELETE FROM [Hang] WHERE [MaHang] = @MaHang"
                InsertCommand="INSERT INTO [Hang] ([MaHang], [TenHang], [GiaHang], [MoTa],[SoLuong], [Anh], [MaDanhMuc], [ThoiGianNhap]) VALUES (@MaHang, @TenHang, @GiaHang, @MoTa, @SoLuong, @Anh, @MaDanhMuc, @ThoiGianNhap)"
                SelectCommand="SELECT * FROM [Hang] WHERE ([MaDanhMuc] = @MaDanhMuc) and (MaHang like '%'+@search+'%' or TenHang like  '%'+@search+'%'  or LTRIM(RTRIM(@search)) = '')"
                UpdateCommand="UPDATE [Hang] SET [TenHang] = @TenHang, [GiaHang] = @GiaHang, [MoTa] = @MoTa, [SoLuong]= @SoLuong, [Anh] = @Anh, [MaDanhMuc] = @MaDanhMuc, [ThoiGianNhap] = @ThoiGianNhap WHERE [MaHang] = @MaHang">
                <DeleteParameters>
                    <asp:Parameter Name="MaHang" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="MaHang" Type="String" />
                    <asp:Parameter Name="TenHang" Type="String" />
                    <asp:Parameter Name="GiaHang" Type="Int32" />
                    <asp:Parameter Name="MoTa" Type="String" />
                    <asp:Parameter Name="SoLuong" Type="Int32" />
                    <asp:Parameter Name="Anh" Type="String" />
                    <asp:Parameter Name="MaDanhMuc" Type="String" />
                    <asp:Parameter DbType="Date" Name="ThoiGianNhap" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="ddlDanhMuc" Name="MaDanhMuc" PropertyName="SelectedValue" Type="String" />
                    <asp:ControlParameter ControlID="txtSearchBox" Name="search" PropertyName="Text" DefaultValue=" " />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="TenHang" Type="String" />
                    <asp:Parameter Name="GiaHang" Type="Int32" />
                    <asp:Parameter Name="MoTa" Type="String" />
                    <asp:Parameter Name="SoLuong" Type="Int32" />
                    <asp:Parameter Name="Anh" Type="String" />
                    <asp:Parameter Name="MaDanhMuc" Type="String" />
                    <asp:Parameter DbType="Date" Name="ThoiGianNhap" />
                    <asp:Parameter Name="MaHang" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>

        <h1>Quản lý hàng</h1>

        <div class="manager-header">
            <div class="mh-left">
                <asp:DropDownList ID="ddlDanhMuc" runat="server" AutoPostBack="True" 
                    DataSourceID="sqldsDanhMuc" DataTextField="TenDanhMuc" DataValueField="MaDanhMuc" CssClass="ddl"></asp:DropDownList>
                <a href="ThemHang.aspx" class="btn">+ Thêm mới</a>
            </div>
            <div class="mh-right">
                <label for="txtSearchBox">Tìm kiếm:</label>
                <asp:TextBox ID="txtSearchBox" runat="server" AutoPostBack="true" placeholder="Nhập từ khóa..."></asp:TextBox>
            </div>
        </div>

       <div class="gridview-container">
    <asp:GridView ID="GridView1" runat="server"
        AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False"
        DataKeyNames="MaHang" DataSourceID="sqldsHang"
        CssClass="table table-hover" GridLines="Horizontal" PageSize="5" Width="100%">
        <Columns>
            <asp:BoundField DataField="MaHang" HeaderText="Mã hàng" ReadOnly="True" SortExpression="MaHang" />
            <asp:BoundField DataField="TenHang" HeaderText="Tên hàng" SortExpression="TenHang" />
            <asp:BoundField DataField="GiaHang" HeaderText="Giá" SortExpression="GiaHang" DataFormatString="{0:N0}₫" />
            <asp:BoundField DataField="MoTa" HeaderText="Mô tả" SortExpression="MoTa" />
            <asp:BoundField DataField="SoLuong" HeaderText="Số lượng" SortExpression="SoLuong" />
            <asp:ImageField DataImageUrlField="Anh" DataImageUrlFormatString="~/public/images/{0}" HeaderText="Ảnh" ControlStyle-Width="150px" ControlStyle-Height="200px" />
            <asp:BoundField DataField="ThoiGianNhap" HeaderText="Thời gian nhập" SortExpression="ThoiGianNhap" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:HyperLinkField DataNavigateUrlFields="MaHang" DataNavigateUrlFormatString="~/CapNhatHang.aspx?maHang={0}" Text="Sửa" />
            <asp:TemplateField HeaderText="Xóa">
                <ItemTemplate>
                    <asp:LinkButton ID="btnDelete" runat="server"
                        CommandName="Delete"
                        Text="Xóa"
                        ForeColor="Red"
                        OnClientClick="return confirm('Bạn có chắc chắn muốn xóa mặt hàng này không?');">
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        <HeaderStyle CssClass="table-header" />
        <PagerStyle CssClass="aspNet-GridView-Pager" />
    </asp:GridView>
</div>

    </form>
</asp:Content>
