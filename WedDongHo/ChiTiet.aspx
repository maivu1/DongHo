<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="ChiTiet.aspx.cs" Inherits="WedDongHo.ChiTiet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }

        .product-detail-container {
            display: flex;
            justify-content: center;
            align-items: flex-start;
            gap: 40px;
            padding: 40px;
        }

        .product-image {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 20px;
        }

        .product-info {
            width: 420px;
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 25px 30px;
        }

        .product-info h2 {
            font-size: 22px;
            color: #333;
            margin-bottom: 20px;
            border-bottom: 2px solid #ff6600;
            padding-bottom: 10px;
        }

        .product-description {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            margin: 40px auto;
            width: 80%;
            padding: 20px;
        }

        .product-description h3 {
            font-size: 20px;
            margin-bottom: 15px;
            color: #444;
        }

        .gv-style {
            width: 100%;
            border: none;
            border-collapse: collapse;
        }

        .gv-style th {
            background-color: #ff6600;
            color: white;
            padding: 10px;
            text-align: left;
        }

        .gv-style td {
            background-color: #fefefe;
            padding: 10px;
            border-bottom: 1px solid #eee;
        }

        .gv-style tr:hover td {
            background-color: #fff5e6;
        }

        .add-btn {
            background-color: #ff6600;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .add-btn:hover {
            background-color: #ff4500;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <asp:SqlDataSource ID="SqlDsChiTiet" runat="server" 
        ConnectionString="<%$ ConnectionStrings:Shop %>" 
        SelectCommand="SELECT * FROM [Hang] WHERE ([MaHang] = @MaHang)">
        <SelectParameters>
            <asp:QueryStringParameter Name="MaHang" QueryStringField="MaHang" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <div class="product-detail-container">
        <!-- Hình ảnh -->
        <div class="product-image">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                DataSourceID="SqlDsChiTiet" Width="300px" ShowHeader="False" BorderStyle="None">
                <Columns>
                    <asp:ImageField DataImageUrlField="Anh" 
                        DataImageUrlFormatString="~/public/images/{0}" 
                        ShowHeader="False">
                        <ControlStyle Height="400px" Width="300px" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:ImageField>
                </Columns>
            </asp:GridView>
        </div>

        <!-- Thông tin -->
        <div class="product-info">
            <h2>Thông tin sản phẩm</h2>
            <asp:GridView ID="gvChiTietHang" runat="server" AutoGenerateColumns="False" 
                DataSourceID="SqlDsChiTiet" CssClass="gv-style"
                OnRowCommand="gvChiTietHang_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaHang" HeaderText="Mã hàng" />
                    <asp:BoundField DataField="TenHang" HeaderText="Tên hàng" />
                    <asp:BoundField DataField="GiaHang" HeaderText="Giá (VNĐ)" DataFormatString="{0:N0}" />
                    <asp:ButtonField Text="Thêm vào giỏ" ButtonType="Button" 
                        ControlStyle-CssClass="add-btn" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- Mô tả -->
    <div class="product-description">
        <h3>Mô tả sản phẩm</h3>
        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" 
            DataSourceID="SqlDsChiTiet" Width="100%" ShowHeader="False" BorderStyle="None">
            <Columns>
                <asp:BoundField DataField="MoTa" />
            </Columns>
        </asp:GridView>
    </div>

</asp:Content>
