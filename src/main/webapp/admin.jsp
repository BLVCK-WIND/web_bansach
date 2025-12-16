<%@page import="Model.donhanginfo"%>
<%@page import="Model.donhanginfo.ChiTietSanPham"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Quản Trị Cửa Hàng Sách</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            background: #f8f9fc;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .navbar-brand {
            font-weight: 700;
            font-size: 24px;
            color: white !important;
        }
        
        .nav-link {
            color: rgba(255, 255, 255, 0.85) !important;
            font-weight: 500;
            transition: all 0.3s;
            padding: 10px 15px !important;
            border-radius: 5px;
        }
        
        .nav-link:hover {
            color: white !important;
            background: rgba(255, 255, 255, 0.1);
        }
        
        .nav-link.active {
            color: white !important;
            background: rgba(255, 255, 255, 0.2);
        }
        
        .dashboard-header {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }
        
        .dashboard-header h2 {
            color: #1e3c72;
            font-weight: 700;
            margin: 0;
        }
        
        .dashboard-header .date-info {
            color: #6c757d;
            font-size: 14px;
            margin-top: 5px;
        }
        
        .revenue-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s, box-shadow 0.3s;
            height: 100%;
            position: relative;
            overflow: hidden;
        }
        
        .revenue-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
        }
        
        .revenue-card.today::before {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .revenue-card.month::before {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        .revenue-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
        }
        
        .revenue-card .icon-wrapper {
            width: 60px;
            height: 60px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin-bottom: 15px;
        }
        
        .revenue-card.today .icon-wrapper {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .revenue-card.month .icon-wrapper {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }
        
        .revenue-card .label {
            color: #6c757d;
            font-size: 14px;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }
        
        .revenue-card .amount {
            font-size: 32px;
            font-weight: 700;
            color: #2c3e50;
            margin: 0;
        }
        
        .orders-table-wrapper {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-top: 30px;
        }
        
        .orders-table-wrapper h4 {
            color: #1e3c72;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .orders-table-wrapper h4 i {
            font-size: 24px;
        }
        
        .table {
            margin-bottom: 0;
        }
        
        .table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .table thead th {
            border: none;
            font-weight: 600;
            padding: 15px;
            vertical-align: middle;
        }
        
        .table tbody tr {
            transition: background 0.2s;
        }
        
        .table tbody tr:hover {
            background: #f8f9fc;
        }
        
        .table tbody td {
            padding: 15px;
            vertical-align: middle;
            border-bottom: 1px solid #e9ecef;
        }
        
        .product-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        
        .product-list li {
            padding: 5px 0;
            border-bottom: 1px dashed #dee2e6;
        }
        
        .product-list li:last-child {
            border-bottom: none;
        }
        
        .product-name {
            color: #495057;
            font-weight: 500;
        }
        
        .product-qty {
            background: #e7f3ff;
            color: #0066cc;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 8px;
        }
        
        .product-price {
            color: #6c757d;
            font-size: 14px;
        }
        
        .total-price {
            font-size: 18px;
            font-weight: 700;
            color: #28a745;
        }
        
        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: #6c757d;
        }
        
        .empty-state i {
            font-size: 64px;
            color: #dee2e6;
            margin-bottom: 20px;
        }
        
        .empty-state h5 {
            color: #495057;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="adminServlet">
                <i class="fas fa-store me-2"></i>
                BookStore Admin
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="adminServlet">
                            <i class="fas fa-home me-1"></i> Trang Chủ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="loaiAdminServlet">
                            <i class="fas fa-list me-1"></i> Quản Lý Loại
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="adminSachServlet">
                            <i class="fas fa-book me-1"></i> Quản Lý Sách
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="adminXacNhanDonServlet">
                            <i class="fas fa-check-circle me-1"></i> Xác Nhận Đơn
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="adminDanhSachDonServlet">
                            <i class="fas fa-clipboard-list me-1"></i> Danh Sách Đơn
                        </a>
                    </li>
                    <li class="nav-item">
                        <%
                        Boolean adminLoggedIn = (Boolean) request.getAttribute("adminLoggedIn");
                        String adminUsername = (String) request.getAttribute("adminUsername");
                        String adminHoten = (String) request.getAttribute("adminHoten");

                        if (adminLoggedIn != null && adminLoggedIn) {
                        %>
                        <a class="nav-link" href="admindangnhapServlet?action=logout">
                            <i class="fas fa-user-shield me-1"></i> 
                            <strong><%=adminHoten != null ? adminHoten : adminUsername%></strong> | Đăng Xuất
                        </a>
                        <%
                        } else {
                        %>
                        <a class="nav-link" href="admindangnhapServlet">
                            <i class="fas fa-sign-in-alt me-1"></i> Đăng Nhập
                        </a>
                        <%
                        }
                        %>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container-fluid mt-4">
        <%
        Long doanhThuHomNay = (Long) request.getAttribute("doanhThuHomNay");
        Long doanhThuThang = (Long) request.getAttribute("doanhThuThang");
        ArrayList<donhanginfo> dsDonHangHomNay = (ArrayList<donhanginfo>) request.getAttribute("dsDonHangHomNay");
        
        if (doanhThuHomNay == null) doanhThuHomNay = 0L;
        if (doanhThuThang == null) doanhThuThang = 0L;
        if (dsDonHangHomNay == null) dsDonHangHomNay = new ArrayList<>();
        
        SimpleDateFormat sdf = new SimpleDateFormat("EEEE, dd/MM/yyyy");
        String currentDate = sdf.format(new Date());
        %>
        
        <!-- Dashboard Header -->
        <div class="dashboard-header">
            <h2><i class="fas fa-chart-line me-2"></i>Dashboard - Tổng Quan</h2>
            <div class="date-info">
                <i class="far fa-calendar-alt me-1"></i> <%= currentDate %>
            </div>
        </div>
        
        <!-- Revenue Cards -->
        <div class="row mb-4">
            <div class="col-md-6 mb-3">
                <div class="revenue-card today">
                    <div class="icon-wrapper">
                        <i class="fas fa-calendar-day"></i>
                    </div>
                    <div class="label">Doanh Thu Hôm Nay</div>
                    <h3 class="amount"><%= String.format("%,d", doanhThuHomNay) %> VNĐ</h3>
                </div>
            </div>
            <div class="col-md-6 mb-3">
                <div class="revenue-card month">
                    <div class="icon-wrapper">
                        <i class="fas fa-calendar-alt"></i>
                    </div>
                    <div class="label">Doanh Thu Tháng Này</div>
                    <h3 class="amount"><%= String.format("%,d", doanhThuThang) %> VNĐ</h3>
                </div>
            </div>
        </div>
        
        <!-- Orders Table -->
        <div class="orders-table-wrapper">
            <h4>
                <i class="fas fa-shopping-bag"></i>
                Đơn Hàng Chờ Xác Nhận Hôm Nay 
                <span class="badge bg-primary ms-2"><%= dsDonHangHomNay.size() %></span>
            </h4>
            
            <% if (!dsDonHangHomNay.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Họ Tên</th>
                            <th>Địa Chỉ</th>
                            <th>Số Điện Thoại</th>
                            <th style="width: 30%;">Danh Sách Sản Phẩm</th>
                            <th class="text-end">Tổng Tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        int stt = 1;
                        for (donhanginfo dh : dsDonHangHomNay) {
                        %>
                        <tr>
                            <td><strong>#<%= stt++ %></strong></td>
                            <td>
                                <i class="fas fa-user me-2 text-primary"></i>
                                <%= dh.getHoten() %>
                            </td>
                            <td>
                                <i class="fas fa-map-marker-alt me-2 text-danger"></i>
                                <%= dh.getDiachi() %>
                            </td>
                            <td>
                                <i class="fas fa-phone me-2 text-success"></i>
                                <%= dh.getSodt() %>
                            </td>
                            <td>
                                <ul class="product-list">
                                    <% for (ChiTietSanPham sp : dh.getDanhSachSanPham()) { %>
                                    <li>
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <span class="product-name">
                                                    <i class="fas fa-book me-1 text-warning"></i>
                                                    <%= sp.getTensach() %>
                                                </span>
                                                <span class="product-qty">x<%= sp.getSoluong() %></span>
                                            </div>
                                            <div class="product-price">
                                                <%= String.format("%,d", sp.getSoluong()*sp.getGia()) %> đ
                                            </div>
                                        </div>
                                    </li>
                                    <% } %>
                                </ul>
                            </td>
                            <td class="text-end">
                                <div class="total-price">
                                    <%= String.format("%,d", dh.getTongTien()) %> VNĐ
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <h5>Chưa có đơn hàng nào hôm nay</h5>
                <p class="text-muted">Các đơn hàng mới sẽ xuất hiện tại đây</p>
            </div>
            <% } %>
        </div>
    </div>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>