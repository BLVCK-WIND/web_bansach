<%@page import="Model.donhangadmin"%>
<%@page import="Model.chitietdonhang"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Đơn Hàng - Admin</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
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
        
        .page-header {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }
        
        .page-header h2 {
            color: #1e3c72;
            font-weight: 700;
            margin: 0;
        }
        
        .filter-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 30px;
        }
        
        .filter-card h5 {
            color: #1e3c72;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .form-control, .form-select {
            border-radius: 10px;
            border: 1px solid #ddd;
            padding: 12px 15px;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        
        .btn-filter {
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            transition: all 0.3s;
        }
        
        .btn-filter:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
            color: white;
        }
        
        .btn-reset {
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            background: #6c757d;
            color: white;
            border: none;
            transition: all 0.3s;
        }
        
        .btn-reset:hover {
            background: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(108, 117, 125, 0.3);
        }
        
        .orders-table-wrapper {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
        }
        
        .orders-table-wrapper h4 {
            color: #1e3c72;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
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
        
        .badge {
            padding: 8px 15px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85rem;
        }
        
        .btn-action {
            padding: 8px 15px;
            border-radius: 8px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            color: white;
            text-decoration: none;
            display: inline-block;
            font-size: 0.875rem;
        }
        
        .btn-chitiet {
            background: linear-gradient(135deg, #9b59b6 0%, #8e44ad 100%);
        }
        
        .btn-chitiet:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(155, 89, 182, 0.3);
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
        
        .modal-content {
            border-radius: 15px;
        }
        
        .modal-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0;
        }
        
        .product-item {
            padding: 15px;
            border-bottom: 1px solid #e9ecef;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .product-item:last-child {
            border-bottom: none;
        }
        
        .product-img {
            width: 60px;
            height: 75px;
            object-fit: cover;
            border-radius: 8px;
        }
        
        .product-info {
            flex: 1;
        }
        
        .product-name {
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }
        
        .product-price {
            color: #667eea;
            font-weight: 600;
        }
        
        .stats-badge {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            color: #667eea;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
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
                        <a class="nav-link" href="adminServlet">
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
                        <a class="nav-link active" href="adminDanhSachDonServlet">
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
        ArrayList<donhangadmin> dsDonHang = (ArrayList<donhangadmin>) request.getAttribute("dsDonHang");
        Integer selectedTrangthai = (Integer) request.getAttribute("selectedTrangthai");
        String searchKeyword = (String) request.getAttribute("searchKeyword");
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
        
        if (dsDonHang == null) dsDonHang = new ArrayList<>();
        %>
        
        <div class="page-header">
            <h2><i class="fas fa-clipboard-list me-2"></i>Danh Sách Đơn Hàng</h2>
        </div>
        
        <!-- Filter Card -->
        <div class="filter-card">
            <h5><i class="fas fa-filter me-2"></i>Bộ Lọc</h5>
            <form method="get" action="adminDanhSachDonServlet">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label fw-bold">
                            <i class="fas fa-list-ul me-1"></i>
                            Trạng Thái
                        </label>
                        <select name="trangthai" class="form-select">
                            <option value="">Tất cả trạng thái</option>
                            <option value="0" <%= selectedTrangthai != null && selectedTrangthai == 0 ? "selected" : "" %>>
                                Chưa xác nhận
                            </option>
                            <option value="1" <%= selectedTrangthai != null && selectedTrangthai == 1 ? "selected" : "" %>>
                                Chờ xác nhận
                            </option>
                            <option value="2" <%= selectedTrangthai != null && selectedTrangthai == 2 ? "selected" : "" %>>
                                Chờ giao hàng
                            </option>
                            <option value="3" <%= selectedTrangthai != null && selectedTrangthai == 3 ? "selected" : "" %>>
                                Hoàn tất
                            </option>
                        </select>
                    </div>
                    <div class="col-md-5">
                        <label class="form-label fw-bold">
                            <i class="fas fa-search me-1"></i>
                            Tìm Kiếm
                        </label>
                        <input type="text" name="search" class="form-control" 
                               placeholder="Tìm theo tên khách hàng hoặc mã đơn hàng..."
                               value="<%= searchKeyword != null ? searchKeyword : "" %>">
                    </div>
                    <div class="col-md-3 d-flex align-items-end gap-2">
                        <button type="submit" class="btn-filter flex-fill">
                            <i class="fas fa-search me-2"></i>Tìm Kiếm
                        </button>
                        <a href="adminDanhSachDonServlet" class="btn-reset">
                            <i class="fas fa-redo me-2"></i>Reset
                        </a>
                    </div>
                </div>
            </form>
        </div>
        
        <!-- Orders Table -->
        <div class="orders-table-wrapper">
            <h4>
                <span>
                    <i class="fas fa-shopping-bag me-2"></i>
                    Danh Sách Đơn Hàng
                </span>
                <span class="stats-badge">
                    Tổng: <%= dsDonHang.size() %> đơn hàng
                </span>
            </h4>
            
            <% if (!dsDonHang.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Mã ĐH</th>
                            <th>Khách Hàng</th>
                            <th>Địa Chỉ</th>
                            <th>SĐT</th>
                            <th>Ngày Đặt</th>
                            <th>Trạng Thái</th>
                            <th>SL Loại</th>
                            <th class="text-end">Tổng Tiền</th>
                            <th class="text-center">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        for (donhangadmin dh : dsDonHang) {
                        %>
                        <tr>
                            <td><strong>#<%= dh.getMaHoaDon() %></strong></td>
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
							    <i class="far fa-calendar-alt me-1"></i>
							    <%= dh.getNgayHienThi() != null ? sdf.format(dh.getNgayHienThi()) : "Chưa rõ" %>
							</td>
                            <td>
                                <span class="badge <%= dh.getTrangthaiClass() %>">
                                    <%= dh.getTrangthaiText() %>
                                </span>
                            </td>
                            <td><%= dh.getSoluongsp() %></td>
                            <td class="text-end">
                                <strong class="text-danger">
                                    <%= String.format("%,d", dh.getTongtien()) %> ₫
                                </strong>
                            </td>
                            <td class="text-center">
                                <button class="btn-action btn-chitiet" 
                                        data-bs-toggle="modal" 
                                        data-bs-target="#modalChiTiet" 
                                        onclick="xemChiTiet(<%= dh.getMaHoaDon() %>)">
                                    <i class="fas fa-eye me-1"></i> Chi tiết
                                </button>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <h5>Không tìm thấy đơn hàng nào</h5>
                <p class="text-muted">Thử thay đổi bộ lọc hoặc tìm kiếm khác</p>
            </div>
            <% } %>
        </div>
    </div>

    <!-- Modal Chi Tiết -->
    <div class="modal fade" id="modalChiTiet" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="fas fa-info-circle me-2"></i>
                        Chi Tiết Đơn Hàng
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body" id="modalContent">
                    <div class="text-center">
                        <div class="spinner-border text-primary" role="status">
                            <span class="visually-hidden">Loading...</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    function xemChiTiet(maHoaDon) {
        fetch('adminDanhSachDonServlet?action=xemchitiet&mahd=' + maHoaDon)
            .then(response => response.text())
            .then(html => {
                const parser = new DOMParser();
                const doc = parser.parseFromString(html, 'text/html');
                const chiTiet = doc.querySelector('#chiTietData');
                if (chiTiet) {
                    document.getElementById('modalContent').innerHTML = chiTiet.innerHTML;
                }
            });
    }
    </script>
    
    <%
    ArrayList<chitietdonhang> chiTietDonHang = (ArrayList<chitietdonhang>) request.getAttribute("chiTietDonHang");
    Long maHoaDonChiTiet = (Long) request.getAttribute("maHoaDonChiTiet");
    if (chiTietDonHang != null && maHoaDonChiTiet != null) {
    %>
    <div id="chiTietData" style="display: none;">
        <h6 class="mb-3">Đơn hàng #<%= maHoaDonChiTiet %></h6>
        <% 
        long tongTien = 0;
        for (chitietdonhang ct : chiTietDonHang) { 
            tongTien += ct.getThanhTien();
        %>
        <div class="product-item">
            <img src="<%= ct.getAnh() %>" class="product-img" alt="<%= ct.getTenSach() %>">
            <div class="product-info">
                <div class="product-name"><%= ct.getTenSach() %></div>
                <div class="product-price">
                    <%= String.format("%,d", ct.getGia()) %> ₫ x <%= ct.getSoLuongMua() %> = 
                    <strong><%= String.format("%,d", ct.getThanhTien()) %> ₫</strong>
                </div>
            </div>
        </div>
        <% } %>
        <div class="text-end mt-3 pt-3 border-top">
            <h5>Tổng tiền: <span class="text-danger"><%= String.format("%,d", tongTien) %> ₫</span></h5>
        </div>
    </div>
    <% } %>
</body>
</html>