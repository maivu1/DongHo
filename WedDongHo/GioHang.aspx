<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="GioHang.aspx.cs" Inherits="WedDongHo.GioHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <title>Giỏ hàng</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f5f6fa;
        }

        .cart-container {
            max-width: 950px;
            margin: 50px auto;
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.1);
            padding: 40px;
            transition: all 0.3s ease;
        }

        .cart-container:hover {
            box-shadow: 0 6px 30px rgba(0, 0, 0, 0.15);
        }

        .cart-title {
            text-align: center;
            font-size: 38px;
            font-weight: 700;
            color: #ff6600;
            margin-bottom: 30px;
            text-transform: uppercase;
        }

        .gridview {
            width: 100%;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
        }

        .gridview th {
            background: linear-gradient(45deg, #ff6600, #ff944d);
            color: white;
            text-align: center;
            padding: 12px;
            font-size: 17px;
        }

        .gridview td {
            padding: 12px;
            text-align: center;
            font-size: 16px;
            color: #333;
            border-bottom: 1px solid #eee;
        }

        .gridview tr:hover {
            background-color: #fff8f0;
        }

        .gridview input[type="text"] {
            width: 65px;
            padding: 5px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 6px;
            transition: 0.3s;
        }

        .gridview input[type="text"]:focus {
            border-color: #ff6600;
            box-shadow: 0 0 5px rgba(255, 102, 0, 0.3);
        }

        .cart-summary {
            text-align: right;
            margin-top: 25px;
            font-size: 20px;
            font-weight: 500;
        }

        .cart-summary span {
            color: #ff6600;
            font-weight: bold;
            font-size: 26px;
        }

        .cart-buttons {
            text-align: center;
            margin-top: 30px;
        }

        .btn-orange {
            background-color: #ff6600;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 12px 28px;
            font-size: 18px;
            font-weight: 600;
            margin: 0 10px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-orange:hover {
            background-color: #e65c00;
            transform: translateY(-2px);
        }

        .cart-message {
            text-align: center;
            color: red;
            font-weight: bold;
            margin-top: 15px;
        }

        .empty-cart {
            text-align: center;
            font-size: 18px;
            padding: 30px;
            color: #777;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="cart-container">
        <div class="cart-title">🛒 Giỏ hàng của bạn</div>

        <asp:GridView ID="gvGioHang" runat="server" CssClass="gridview"
            AutoGenerateColumns="False" DataKeyNames="MaHang,Gia" GridLines="None"
            OnRowDataBound="gvGioHang_RowDataBound">
            <Columns>
                <asp:BoundField DataField="MaHang" HeaderText="Mã Hàng" />
                <asp:TemplateField HeaderText="Tên hàng">
                    <ItemTemplate>
                        <asp:Label ID="labTenHang" runat="server" Text='<%# Eval("TenHang") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="Gia" HeaderText="Giá" DataFormatString="{0:N0} VNĐ" />

                <asp:TemplateField HeaderText="Số lượng">
                    <ItemTemplate>
                        <asp:TextBox ID="txtSoLuong" runat="server" Text='<%# Eval("SoLuong") %>'
                            AutoPostBack="true" OnTextChanged="txtSoLuong_TextChanged"></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Thành tiền">
                    <ItemTemplate>
                        <asp:Label ID="labThanhTien" runat="server" 
                            Text='<%# string.Format("{0:N0} VNĐ", Eval("ThanhTien")) %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

            <EmptyDataTemplate>
                <div class="empty-cart">🛍️ Giỏ hàng trống. Hãy tiếp tục mua sắm nhé!</div>
            </EmptyDataTemplate>
        </asp:GridView>

        <div class="cart-summary">
            Tổng cộng: <span><asp:Label ID="labTongTien" runat="server"></asp:Label></span> VNĐ
        </div>

        <div class="cart-buttons">
            <asp:Button ID="butTiepTuc" runat="server" CssClass="btn-orange" Text="🛍️ Tiếp tục mua hàng" OnClick="butTiepTuc_Click" />
            <asp:Button ID="butXoaGioHang" runat="server" CssClass="btn-orange" Text="🧹 Xóa giỏ hàng" OnClick="butXoaGioHang_Click" />
            <asp:Button ID="butMua" runat="server" CssClass="btn-orange" Text="💳 Thanh toán" OnClick="butMua_Click" />
        </div>

        <div class="cart-message">
            <asp:Label ID="labThongBao" runat="server"></asp:Label>
            <asp:Label ID="labThongBaoMua" runat="server"></asp:Label>
        </div>

        <asp:SqlDataSource ID="sqldsHoaDon" runat="server" 
    ConnectionString="<%$ ConnectionStrings:Shop %>"
    SelectCommand="SELECT * FROM [HoaDon]"
    InsertCommand="INSERT INTO [HoaDon] ([MaHang], [SoLuong], [TaiKhoan], [NgayMua]) VALUES (@MaHang, @SoLuong, @TaiKhoan, @NgayMua)">
    <InsertParameters>
        <asp:Parameter Name="MaHang" Type="String" />
        <asp:Parameter Name="SoLuong" Type="Int32" />
        <asp:Parameter Name="TaiKhoan" Type="String" />
        <asp:Parameter Name="NgayMua" Type="DateTime" />
    </InsertParameters>
</asp:SqlDataSource>
    </div>
</asp:Content>
