<%@ Page Title="Trang chủ" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="WedDongHo.index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Trang chủ</title>
    <style>
        .category-section {
            margin-bottom: 50px;
            border-bottom: 2px solid #ddd;
            padding-bottom: 20px;
        }
        .category-title {
            color: #2c3e50;
            font-weight: bold;
            text-transform: uppercase;
            margin: 20px 0;
            border-left: 5px solid #007bff;
            padding-left: 10px;
        }
        .item {
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            background-color: #fff;
            transition: all 0.3s ease;
            margin-bottom: 25px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        .item:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .item img {
            width: 100%;
            border-radius: 10px 10px 0 0;
            height: 280px;
            object-fit: cover;
        }
        .item h2 {
            font-size: 18px;
            margin: 10px 0 5px;
            color: #333;
        }
        .itemPrice {
            color: #c0392b;
            font-weight: bold;
            margin: 8px 0;
        }
        .item a {
            color: #007bff;
            text-decoration: none;
        }
        .item a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <!-- Nguồn dữ liệu danh mục -->
    <asp:SqlDataSource 
        ID="sqldsCategory" 
        runat="server" 
        ConnectionString="<%$ ConnectionStrings:Shop %>" 
        SelectCommand="SELECT * FROM [DanhMuc]">
    </asp:SqlDataSource>

    <!-- ListView hiển thị danh mục -->
    <asp:ListView ID="ListView2" runat="server" DataKeyNames="MaDanhMuc" DataSourceID="sqldsCategory">
        <ItemTemplate>
            <div class="category-section">
                <asp:HiddenField ID="HiddenField1" runat="server" Value='<%# Eval("MaDanhMuc") %>' />

                <!-- Tiêu đề danh mục -->
                <h2 class="category-title">
                    <a href="Shop.aspx?category=<%# Eval("MaDanhMuc") %>">
                        <%# Eval("TenDanhMuc") %>
                    </a>
                </h2>

                <!-- Dữ liệu sản phẩm (tối đa 6 sản phẩm) -->
                <asp:SqlDataSource 
                    ID="sqlds6Product" 
                    runat="server" 
                    ConnectionString="<%$ ConnectionStrings:Shop %>" 
                    SelectCommand="SELECT TOP 6 * FROM Hang WHERE MaDanhMuc = @MaDanhMuc ORDER BY MaHang DESC">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="HiddenField1" Name="MaDanhMuc" PropertyName="Value" />
                    </SelectParameters>
                </asp:SqlDataSource>

                <!-- ListView hiển thị sản phẩm -->
                <div class="row">
                    <asp:ListView ID="ListView3" runat="server" DataKeyNames="MaHang" DataSourceID="sqlds6Product">
                        <ItemTemplate>
                            <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                                <div class="item">
                                    <a href="ChiTiet.aspx?MaHang=<%# Eval("MaHang") %>">
                                        <img src="public/images/<%# Eval("Anh") %>" alt='<%# Eval("TenHang") %>' />
                                    </a>
                                    <h2><%# Eval("TenHang") %></h2>
                                    <div class="itemPrice"><%# String.Format("{0:N0} ₫", Eval("GiaHang")) %></div>
                                    <a href="ChiTiet.aspx?MaHang=<%# Eval("MaHang") %>">Xem chi tiết</a>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:ListView>
                </div>
            </div>
        </ItemTemplate>
    </asp:ListView>
</asp:Content>
