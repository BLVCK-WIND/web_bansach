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
    <title>Xác Nhận Đơn Hàng - Admin</title>
    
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
        
        .section-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 30px;
        }
        
        .section-title {
            font-size: 1.3rem;
            font-weight: 700;
            color: #1e3c72;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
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
        
        .btn-action {
            padding: 8px 15px;
            border-radius: 8px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            margin: 2px;
            font-size: 0.875rem;
        }
        
        .btn-xacnhan {
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
            color: white;
        }
        
        .btn-xacnhan:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(46, 204, 113, 0.3);
        }
        
        .btn-hoanttat {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            color: white;
        }
        
        .btn-hoanttat:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }
        
        .btn-xoa {
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
            color: white;
        }
        
        .btn-xoa:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.3);
        }
        
        .btn-chitiet {
            background: linear-gradient(135deg, #9b59b6 0%, #8e44ad 100%);
            color: white;
        }
        
        .btn-chitiet:hover {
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
        
        .alert {
            border-radius: 10px;
            border: none;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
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
                        <a class="nav-link active" href="adminXacNhanDonServlet">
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
        String message = (String) request.getAttribute("message");
        if (message != null) {
        %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>
            <%= message %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <% } %>
        
        <div class="page-header">
            <h2><i class="fas fa-check-circle me-2"></i>Xác Nhận Đơn Hàng</h2>
        </div>
        
        <%
        ArrayList<donhangadmin> dsChuaXacNhan = (ArrayList<donhangadmin>) request.getAttribute("dsChuaXacNhan");
        ArrayList<donhangadmin> dsChoXacNhan = (ArrayList<donhangadmin>) request.getAttribute("dsChoXacNhan");
        ArrayList<donhangadmin> dsChoGiaoHang = (ArrayList<donhangadmin>) request.getAttribute("dsChoGiaoHang");
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
        %>
        
        <!-- Đơn hàng chưa xác nhận -->
        <div class="section-card">
            <div class="section-title">
                <i class="fas fa-exclamation-circle text-secondary"></i>
                Đơn Hàng Chưa Xác Nhận
                <span class="badge bg-secondary ms-2"><%= dsChuaXacNhan != null ? dsChuaXacNhan.size() : 0 %></span>
            </div>
            
            <% if (dsChuaXacNhan != null && !dsChuaXacNhan.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Mã ĐH</th>
                            <th>Khách Hàng</th>
                            <th>Địa Chỉ</th>
                            <th>SĐT</th>
                            <th>SL Loại</th>
                            <th class="text-end">Tổng Tiền</th>
                            <th class="text-center">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (donhangadmin dh : dsChuaXacNhan) { %>
                        <tr>
                            <td><strong>#<%= dh.getMaHoaDon() %></strong></td>
                            <td><%= dh.getHoten() %></td>
                            <td><%= dh.getDiachi() %></td>
                            <td><%= dh.getSodt() %></td>
                            <td><%= dh.getSoluongsp() %></td>
                            <td class="text-end"><strong><%= String.format("%,d", dh.getTongtien()) %> ₫</strong></td>
                            <td class="text-center">
                                <button class="btn-action btn-chitiet" data-bs-toggle="modal" data-bs-target="#modalChiTiet" 
                                        onclick="xemChiTiet(<%= dh.getMaHoaDon() %>)">
                                    <i class="fas fa-eye me-1"></i> Chi tiết
                                </button>
                                <a href="adminXacNhanDonServlet?action=xoa&mahd=<%= dh.getMaHoaDon() %>" 
                                   class="btn-action btn-xoa"
                                   onclick="return confirm('Bạn có chắc muốn xóa đơn hàng #<%= dh.getMaHoaDon() %>?')">
                                    <i class="fas fa-trash me-1"></i> Xóa
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <h5>Không có đơn hàng chưa xác nhận</h5>
            </div>
            <% } %>
        </div>
        
        <!-- Đơn hàng chờ xác nhận -->
        <div class="section-card">
            <div class="section-title">
                <i class="fas fa-clock text-warning"></i>
                Đơn Hàng Chờ Xác Nhận
                <span class="badge bg-warning ms-2"><%= dsChoXacNhan != null ? dsChoXacNhan.size() : 0 %></span>
            </div>
            
            <% if (dsChoXacNhan != null && !dsChoXacNhan.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Mã ĐH</th>
                            <th>Khách Hàng</th>
                            <th>Địa Chỉ</th>
                            <th>SĐT</th>
                            <th>Ngày Đặt</th>
                            <th>SL SP</th>
                            <th class="text-end">Tổng Tiền</th>
                            <th class="text-center">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (donhangadmin dh : dsChoXacNhan) { %>
                        <tr>
                            <td><strong>#<%= dh.getMaHoaDon() %></strong></td>
                            <td><%= dh.getHoten() %></td>
                            <td><%= dh.getDiachi() %></td>
                            <td><%= dh.getSodt() %></td>
                            <td><%= sdf.format(dh.getNgayMua()) %></td>
                            <td><%= dh.getSoluongsp() %></td>
                            <td class="text-end"><strong><%= String.format("%,d", dh.getTongtien()) %> ₫</strong></td>
                            <td class="text-center">
                                <button class="btn-action btn-chitiet" data-bs-toggle="modal" data-bs-target="#modalChiTiet" 
                                        onclick="xemChiTiet(<%= dh.getMaHoaDon() %>)">
                                    <i class="fas fa-eye me-1"></i> Chi tiết
                                </button>
                                <a href="adminXacNhanDonServlet?action=xacnhan&mahd=<%= dh.getMaHoaDon() %>" 
                                   class="btn-action btn-xacnhan"
                                   onclick="return confirm('Xác nhận đơn hàng #<%= dh.getMaHoaDon() %>?')">
                                    <i class="fas fa-check me-1"></i> Xác nhận
                                </a>
                                <a href="adminXacNhanDonServlet?action=xoa&mahd=<%= dh.getMaHoaDon() %>" 
                                   class="btn-action btn-xoa"
                                   onclick="return confirm('Bạn có chắc muốn xóa đơn hàng #<%= dh.getMaHoaDon() %>?')">
                                    <i class="fas fa-trash me-1"></i> Xóa
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <h5>Không có đơn hàng chờ xác nhận</h5>
            </div>
            <% } %>
        </div>
        
        <!-- Đơn hàng chờ giao hàng -->
        <div class="section-card">
            <div class="section-title">
                <i class="fas fa-shipping-fast text-info"></i>
                Đơn Hàng Chờ Giao Hàng
                <span class="badge bg-info ms-2"><%= dsChoGiaoHang != null ? dsChoGiaoHang.size() : 0 %></span>
            </div>
            
            <% if (dsChoGiaoHang != null && !dsChoGiaoHang.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Mã ĐH</th>
                            <th>Khách Hàng</th>
                            <th>Địa Chỉ</th>
                            <th>SĐT</th>
                            <th>Ngày Đặt</th>
                            <th>SL SP</th>
                            <th class="text-end">Tổng Tiền</th>
                            <th class="text-center">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (donhangadmin dh : dsChoGiaoHang) { %>
                        <tr>
                            <td><strong>#<%= dh.getMaHoaDon() %></strong></td>
                            <td><%= dh.getHoten() %></td>
                            <td><%= dh.getDiachi() %></td>
                            <td><%= dh.getSodt() %></td>
                            <td><%= sdf.format(dh.getNgayMua()) %></td>
                            <td><%= dh.getSoluongsp() %></td>
                            <td class="text-end"><strong><%= String.format("%,d", dh.getTongtien()) %> ₫</strong></td>
                            <td class="text-center">
                                <button class="btn-action btn-chitiet" data-bs-toggle="modal" data-bs-target="#modalChiTiet" 
                                        onclick="xemChiTiet(<%= dh.getMaHoaDon() %>)">
                                    <i class="fas fa-eye me-1"></i> Chi tiết
                                </button>
                                <a href="adminXacNhanDonServlet?action=hoanttat&mahd=<%= dh.getMaHoaDon() %>" 
                                   class="btn-action btn-hoanttat"
                                   onclick="return confirm('Xác nhận đơn hàng #<%= dh.getMaHoaDon() %> đã hoàn tất?')">
                                    <i class="fas fa-check-double me-1"></i> Hoàn tất
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <h5>Không có đơn hàng chờ giao</h5>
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
        fetch('adminXacNhanDonServlet?action=xemchitiet&mahd=' + maHoaDon)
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