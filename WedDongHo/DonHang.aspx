<%@ Page Title="Đơn Hàng" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="DonHang.aspx.cs" Inherits="WedDongHo.DonHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Đơn Hàng</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
        }

        .cart-container {
            max-width: 1000px;
            margin: 40px auto;
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.1);
            padding: 30px 40px;
        }

        .cart-container h1 {
            text-align: center;
            color: #2c3e50;
            font-size: 28px;
            margin-bottom: 25px;
        }

        .cart-grid {
            width: 100%;
            border-collapse: collapse;
        }

        .cart-grid th {
            background-color: #007bff;
            color: #fff;
            padding: 12px;
            text-align: center;
            font-weight: bold;
        }

        .cart-grid td {
            padding: 14px;
            border-bottom: 1px solid #e0e0e0;
            text-align: center;
            vertical-align: middle;
        }

        .cart-grid tr:hover {
            background-color: #f2f9ff;
        }

        .cart-grid img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        .cart-footer {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
            padding-top: 15px;
            border-top: 2px solid #007bff;
        }

        .cart-footer label {
            font-size: 18px;
        }

        .cart-total {
            font-size: 22px;
            font-weight: bold;
            color: #e74c3c;
        }

        .empty-message {
            text-align: center;
            font-style: italic;
            color: #888;
            padding: 30px;
        }

        @media (max-width: 768px) {
            .cart-container {
                padding: 20px;
            }

            .cart-grid th,
            .cart-grid td {
                font-size: 14px;
                padding: 10px;
            }

            .cart-footer {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
        }
    </style>

    <div class="cart-container">
        <h1>🛒 Thông Tin Đơn Hàng</h1>

        <asp:GridView ID="gvDonHang" runat="server" AutoGenerateColumns="False" CssClass="cart-grid"
            DataKeyNames="MaHang" DataSourceID="sqldsDonHang" EmptyDataText="Chưa có sản phẩm nào trong giỏ hàng.">

            <Columns>
                <asp:BoundField DataField="MaHang" HeaderText="Mã Hàng" />
                <asp:BoundField DataField="TenHang" HeaderText="Tên Hàng" />
                <asp:BoundField DataField="GiaHang" HeaderText="Giá (VND)" DataFormatString="{0:N0}" />
                <asp:BoundField DataField="SoLuong" HeaderText="Số Lượng" />
                <asp:BoundField DataField="DiaChi" HeaderText="Địa Chỉ Giao Hàng" />
                <asp:TemplateField HeaderText="Thành Tiền">
                    <ItemTemplate>
                        <%# String.Format("{0:N0} VND", Convert.ToDecimal(Eval("GiaHang")) * Convert.ToInt32(Eval("SoLuong"))) %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

            <HeaderStyle BackColor="#007bff" Font-Bold="True" ForeColor="White" />
            <RowStyle BackColor="White" />
            <AlternatingRowStyle BackColor="#f9f9f9" />
        </asp:GridView>

        <div class="cart-footer">
            <asp:Label ID="labDiaChi" runat="server" Font-Bold="True" Text="Địa chỉ giao hàng: "></asp:Label>
            <asp:Label ID="labTongTien" runat="server" CssClass="cart-total" Text=""></asp:Label>
        </div>
    </div>

    <asp:SqlDataSource ID="sqldsDonHang" runat="server" 
        ConnectionString="<%$ ConnectionStrings:Shop %>" 
        SelectCommand="SELECT h.MaHang, h.TenHang, h.GiaHang, hd.SoLuong, tk.DiaChi 
                       FROM HoaDon hd 
                       JOIN Hang h ON hd.MaHang = h.MaHang 
                       JOIN TaiKhoan tk ON hd.TaiKhoan = tk.TaiKhoan
                       WHERE hd.TaiKhoan = @TaiKhoan">
        <SelectParameters>
            <asp:Parameter Name="TaiKhoan" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
