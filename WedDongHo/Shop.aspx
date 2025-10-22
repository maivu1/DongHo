<%@ Page Title="Shop" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Shop.aspx.cs" Inherits="WedDongHo.Shop" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Shop</title>
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .category-title {
            text-align: center;
            font-size: 30px;
            font-weight: bold;
            color: #2c3e50;
            margin-top: 30px;
            margin-bottom: 40px;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
        }

        .category-title::after {
            content: "";
            position: absolute;
            width: 100px;
            height: 4px;
            background-color: #007bff;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            border-radius: 2px;
        }

        .product-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            transition: 0.3s ease;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }

        .product-card img {
            width: 100%;
            height: 280px;
            object-fit: cover;
            border-bottom: 1px solid #eee;
        }

        .product-info {
            padding: 15px;
            text-align: center;
        }

        .product-info h2 {
            font-size: 18px;
            color: #333;
            font-weight: 600;
            margin-bottom: 10px;
            height: 45px;
            overflow: hidden;
        }

        .product-info .price {
            font-size: 18px;
            font-weight: bold;
            color: #c0392b;
            margin-bottom: 10px;
        }

        .product-info a.btn-detail {
            display: inline-block;
            padding: 8px 15px;
            background-color: #007bff;
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: 0.3s ease;
        }

        .product-info a.btn-detail:hover {
            background-color: #0056b3;
        }

        .no-products {
            text-align: center;
            color: #999;
            font-size: 18px;
            margin-top: 50px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <!-- Lấy tên danh mục -->
    <asp:SqlDataSource 
        ID="sqldsCategoryDetail" 
        runat="server" 
        ConnectionString="<%$ ConnectionStrings:Shop %>" 
        SelectCommand="SELECT DISTINCT [TenDanhMuc] FROM [DanhMuc] WHERE ([MaDanhMuc] = @MaDanhMuc)">
        <SelectParameters>
            <asp:QueryStringParameter Name="MaDanhMuc" QueryStringField="category" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:ListView ID="lvCateName" runat="server" DataSourceID="sqldsCategoryDetail">
        <ItemTemplate>
            <h1 class="category-title"><%# Eval("TenDanhMuc") %></h1>
        </ItemTemplate>    
    </asp:ListView>

    <!-- Danh sách sản phẩm -->
    <div class="container">
        <div class="row">
            <asp:SqlDataSource 
                ID="sqldsHang" 
                runat="server" 
                ConnectionString="<%$ ConnectionStrings:Shop %>" 
                SelectCommand="SELECT * FROM [Hang] WHERE ([MaDanhMuc] = @MaDanhMuc)">
                <SelectParameters>
                    <asp:QueryStringParameter Name="MaDanhMuc" QueryStringField="category" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:ListView ID="ListView1" runat="server" DataKeyNames="MaHang" DataSourceID="sqldsHang">
                <ItemTemplate>
                    <div class="col-lg-3 col-md-4 col-sm-6 col-12">
                        <div class="product-card">
                            <a href="ChiTiet.aspx?MaHang=<%# Eval("MaHang") %>">
                                <img src="public/images/<%# Eval("Anh") %>" alt='<%# Eval("TenHang") %>' />
                            </a>
                            <div class="product-info">
                                <h2><%# Eval("TenHang") %></h2>
                                <div class="price"><%# String.Format("{0:N0} ₫", Eval("GiaHang")) %></div>
                                <a href="ChiTiet.aspx?MaHang=<%# Eval("MaHang") %>" class="btn-detail">Xem chi tiết</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>

                <EmptyDataTemplate>
                    <div class="no-products">Hiện chưa có sản phẩm trong danh mục này.</div>
                </EmptyDataTemplate>
            </asp:ListView>
        </div>
    </div>
</asp:Content>
