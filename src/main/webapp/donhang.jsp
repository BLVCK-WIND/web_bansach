<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="Model.donhang" %>
<%@ page import="Model.chitietdonhang" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đơn hàng của tôi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            padding: 0;
            margin: 0;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            padding: 15px 0;
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 24px;
            color: white !important;
            text-decoration: none;
        }
        
        .navbar-nav {
            display: flex;
            list-style: none;
            gap: 20px;
            margin: 0;
            padding: 0;
        }
        
        .nav-link {
            color: rgba(255,255,255,0.9) !important;
            text-decoration: none;
            padding: 8px 12px;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .nav-link:hover {
            background: rgba(255,255,255,0.1);
            color: white !important;
        }
        
        .nav-link.active {
            color: white !important;
            font-weight: 600;
            background: rgba(255,255,255,0.2);
        }
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 30px;
        }
        
        h1 {
            color: #2c3e50;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 3px solid #3498db;
        }
        
        /* Alert styles */
        .alert-custom {
            border-radius: 10px;
            padding: 15px 20px;
            margin-bottom: 20px;
            border-left: 5px solid;
            animation: slideDown 0.5s ease;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .alert-error {
            background: linear-gradient(135deg, rgba(220, 53, 69, 0.1) 0%, rgba(255, 107, 107, 0.1) 100%);
            border-left-color: #dc3545;
            color: #721c24;
        }
        
        .alert-success {
            background: linear-gradient(135deg, rgba(46, 204, 113, 0.1) 0%, rgba(39, 174, 96, 0.1) 100%);
            border-left-color: #28a745;
            color: #155724;
        }
        
        /* Tabs */
        .tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 30px;
            border-bottom: 2px solid #e0e0e0;
            overflow-x: auto;
        }
        
        .tab {
            padding: 12px 20px;
            background: transparent;
            border: none;
            color: #666;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            border-bottom: 3px solid transparent;
            transition: all 0.3s;
            text-decoration: none;
            white-space: nowrap;
        }
        
        .tab:hover {
            color: #3498db;
        }
        
        .tab.active {
            color: #3498db;
            border-bottom-color: #3498db;
        }
        
        .badge {
            display: inline-block;
            padding: 2px 8px;
            background: #e0e0e0;
            border-radius: 12px;
            font-size: 11px;
            margin-left: 5px;
        }
        
        .tab.active .badge {
            background: #3498db;
            color: white;
        }
        
        /* Order card */
        .order-card {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            transition: box-shadow 0.3s;
        }
        
        .order-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .order-id {
            font-size: 16px;
            font-weight: 700;
            color: #2c3e50;
        }
        
        .order-date {
            color: #666;
            font-size: 14px;
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }
        
        .status-chua-xacnhan {
            background: #fff3cd;
            color: #856404;
        }
        
        .status-cho-xacnhan {
            background: #d1ecf1;
            color: #0c5460;
        }
        
        .status-dang-giao {
            background: #cce5ff;
            color: #004085;
        }
        
        .status-hoan-tat {
            background: #d4edda;
            color: #155724;
        }
        
        /* Product item */
        .product-item {
            display: flex;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .product-item:last-child {
            border-bottom: none;
        }
        
        .product-image {
            width: 80px;
            height: 100px;
            object-fit: cover;
            border-radius: 5px;
        }
        
        .product-info {
            flex: 1;
        }
        
        .product-name {
            font-size: 15px;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 8px;
        }
        
        .product-details {
            display: flex;
            gap: 20px;
            font-size: 14px;
            color: #666;
            flex-wrap: wrap;
        }
        
        .product-actions {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        /* Input số lượng */
        .quantity-input {
            width: 60px;
            padding: 5px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        
        /* Buttons */
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary {
            background: #3498db;
            color: white;
        }
        
        .btn-primary:hover {
            background: #2980b9;
        }
        
        .btn-success {
            background: #27ae60;
            color: white;
        }
        
        .btn-success:hover {
            background: #229954;
        }
        
        .btn-danger {
            background: #e74c3c;
            color: white;
        }
        
        .btn-danger:hover {
            background: #c0392b;
        }
        
        .btn-warning {
            background: #f39c12;
            color: white;
        }
        
        .btn-warning:hover {
            background: #d68910;
        }
        
        .btn-secondary {
            background: #95a5a6;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #7f8c8d;
        }
        
        .btn-sm {
            padding: 5px 10px;
            font-size: 12px;
        }
        
        /* Order footer */
        .order-footer {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #e0e0e0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .total-price {
            font-size: 18px;
            font-weight: 700;
            color: #e74c3c;
        }
        
        .order-actions {
            display: flex;
            gap: 10px;
        }
        
        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }
        
        .empty-state i {
            font-size: 64px;
            color: #ddd;
            margin-bottom: 20px;
        }
        
        .empty-state p {
            font-size: 16px;
            margin-bottom: 20px;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .tabs {
                overflow-x: auto;
                flex-wrap: nowrap;
            }
            
            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            
            .product-item {
                flex-direction: column;
            }
            
            .order-footer {
                flex-direction: column;
                gap: 15px;
            }
            
            .order-actions {
                width: 100%;
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>

    <%
        ArrayList<donhang> dsDonHang = (ArrayList<donhang>) request.getAttribute("dsDonHang");
        String error = (String) request.getAttribute("error");
        String success = (String) request.getAttribute("success");
        String currentTab = request.getParameter("tab");
        if (currentTab == null) currentTab = "0";
        
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
        NumberFormat formatter = NumberFormat.getInstance(new Locale("vi", "VN"));
    %>
    <%
    System.out.println("🔍 DEBUG donhang.jsp:");
    System.out.println("   - dsDonHang: " + (dsDonHang == null ? "NULL" : dsDonHang.size()));
    System.out.println("   - currentTab: " + currentTab);
    System.out.println("   - error: " + error);
    System.out.println("   - success: " + success);
    
    if (dsDonHang != null) {
        for (donhang dh : dsDonHang) {
            System.out.println("   - Đơn #" + dh.getMaHoaDon() + 
                             " có " + dh.getChiTiet().size() + " sản phẩm");
        }
    }
%>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid" style="max-width: 1200px; margin: 0 auto;">
            <a class="navbar-brand" href="trangchuServlet">
                <i class="fas fa-book-reader me-2"></i>
                BookStore Online
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link" href="trangchuServlet">
                            <i class="fas fa-home me-1"></i> Trang chủ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="menusachServlet">
                            <i class="fas fa-book me-1"></i> Sách
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="giohangServlet">
                            <i class="fas fa-shopping-cart me-1"></i> Giỏ hàng
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="donhangServlet">
                            <i class="fas fa-shopping-bag me-1"></i> Đơn hàng
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <h1><i class="fas fa-shopping-bag"></i> Đơn hàng của tôi</h1>
        
        <!-- ✅ Hiển thị thông báo lỗi -->
        <% if (error != null) { %>
            <div class="alert-custom alert-error">
                <i class="fas fa-exclamation-triangle me-2"></i>
                <strong>Lỗi!</strong> <%= error %>
            </div>
        <% } %>
        
        <!-- ✅ Hiển thị thông báo thành công -->
        <% if (success != null) { %>
            <div class="alert-custom alert-success">
                <i class="fas fa-check-circle me-2"></i>
                <strong>Thành công!</strong> <%= success %>
            </div>
        <% } %>
        
        <!-- 4 Tabs -->
        <div class="tabs">
            <a href="donhangServlet?tab=0" class="tab <%= currentTab.equals("0") ? "active" : "" %>">
                <i class="fas fa-edit"></i> Chưa xác nhận
                <% if (currentTab.equals("0") && dsDonHang != null) { %>
                    <span class="badge"><%= dsDonHang.size() %></span>
                <% } %>
            </a>
            <a href="donhangServlet?tab=1" class="tab <%= currentTab.equals("1") ? "active" : "" %>">
                <i class="fas fa-clock"></i> Chờ xác nhận
                <% if (currentTab.equals("1") && dsDonHang != null) { %>
                    <span class="badge"><%= dsDonHang.size() %></span>
                <% } %>
            </a>
            <a href="donhangServlet?tab=2" class="tab <%= currentTab.equals("2") ? "active" : "" %>">
                <i class="fas fa-shipping-fast"></i> Đang giao hàng
                <% if (currentTab.equals("2") && dsDonHang != null) { %>
                    <span class="badge"><%= dsDonHang.size() %></span>
                <% } %>
            </a>
            <a href="donhangServlet?tab=3" class="tab <%= currentTab.equals("3") ? "active" : "" %>">
                <i class="fas fa-check-circle"></i> Đã hoàn tất
                <% if (currentTab.equals("3") && dsDonHang != null) { %>
                    <span class="badge"><%= dsDonHang.size() %></span>
                <% } %>
            </a>
        </div>
        
        <!-- Danh sách đơn hàng -->
        <% if (dsDonHang != null && dsDonHang.size() > 0) { 
            for (donhang dh : dsDonHang) {
                String statusClass = "";
                String statusText = "";
                
                if (currentTab.equals("0")) {
                    statusClass = "status-chua-xacnhan";
                    statusText = "Chưa xác nhận";
                } else if (currentTab.equals("1")) {
                    statusClass = "status-cho-xacnhan";
                    statusText = "Chờ xác nhận";
                } else if (currentTab.equals("2")) {
                    statusClass = "status-dang-giao";
                    statusText = "Đang giao hàng";
                } else if (currentTab.equals("3")) {
                    statusClass = "status-hoan-tat";
                    statusText = "Đã hoàn tất";
                }
        %>
            <div class="order-card">
                <!-- Header -->
                <div class="order-header">
                    <div>
                        <div class="order-id">
                            <i class="fas fa-file-invoice"></i> 
                            Đơn hàng #<%= String.format("%04d", dh.getMaHoaDon()) %>
                        </div>
                        <div class="order-date">
						    <i class="far fa-calendar"></i> 
						    <%= dh.getNgayMua() != null ? sdf.format(dh.getNgayMua()) : "Chưa xác định" %>
						</div>
                    </div>
                    <div class="status-badge <%= statusClass %>">
                        <%= statusText %>
                    </div>
                </div>
                
                <!-- Danh sách sản phẩm -->
                <% for (chitietdonhang ct : dh.getChiTiet()) { %>
                    <div class="product-item">
                        <img src="<%= ct.getAnh() %>" alt="<%= ct.getTenSach() %>" class="product-image">
                        
                        <div class="product-info">
                            <div class="product-name"><%= ct.getTenSach() %></div>
                            <div class="product-details">
                                <span><i class="fas fa-money-bill"></i> <%= formatter.format(ct.getGia()) %>đ</span>
                                <span><i class="fas fa-times"></i> x<%= ct.getSoLuongMua() %></span>
                                <span><i class="fas fa-equals"></i> <strong><%= formatter.format(ct.getThanhTien()) %>đ</strong></span>
                            </div>
                        </div>
                        
                        <div class="product-actions">
                            <% if (currentTab.equals("0")) { %>
                                <!-- Tab 1: Chưa xác nhận - Cho phép cập nhật và xóa -->
                                <input type="number" 
                                       class="quantity-input" 
                                       value="<%= ct.getSoLuongMua() %>" 
                                       min="1"
                                       data-mahd="<%= dh.getMaHoaDon() %>"
                                       data-masach="<%= ct.getMaSach() %>"
                                       data-tensach="<%= ct.getTenSach() %>"
                                       onchange="capnhatSoLuong(this)">
                                
                                <button class="btn btn-danger btn-sm" 
                                        onclick="xoaSanPham(<%= dh.getMaHoaDon() %>, '<%= ct.getMaSach() %>', '0')">
                                    <i class="fas fa-trash"></i>
                                </button>
                            <% } %>
                        </div>
                    </div>
                <% } %>
                
                <!-- Footer -->
                <div class="order-footer">
                    <div class="total-price">
                        <i class="fas fa-wallet"></i> Tổng cộng: <%= formatter.format(dh.getTongTien()) %>đ
                    </div>
                    
                    <div class="order-actions">
                        <% if (currentTab.equals("0")) { %>
                            <!-- Tab 1: Chưa xác nhận -->
                            <button class="btn btn-success" onclick="xacNhanDonHang(<%= dh.getMaHoaDon() %>)">
                                <i class="fas fa-check"></i> Xác nhận đặt hàng
                            </button>
                            <button class="btn btn-danger" onclick="xoaDonHang(<%= dh.getMaHoaDon() %>, '0')">
                                <i class="fas fa-times"></i> Hủy đơn
                            </button>
                        <% } else if (currentTab.equals("1")) { %>
                            <!-- Tab 2: Chờ xác nhận - Đợi admin duyệt -->
                            <button class="btn btn-secondary" disabled>
                                <i class="fas fa-hourglass-half"></i> Đang chờ admin xác nhận...
                            </button>
                        <% } else if (currentTab.equals("2")) { %>
                            <!-- Tab 3: Đang giao hàng -->
                            <button class="btn btn-secondary" disabled>
                                <i class="fas fa-truck"></i> Đang vận chuyển...
                            </button>
                        <% } else if (currentTab.equals("3")) { %>
                            <!-- Tab 4: Hoàn tất -->
                            <button class="btn btn-primary" onclick="muaLai(<%= dh.getMaHoaDon() %>)">
                                <i class="fas fa-redo"></i> Mua lại
                            </button>
                            <button class="btn btn-warning" onclick="danhGia(<%= dh.getMaHoaDon() %>)">
                                <i class="fas fa-star"></i> Đánh giá
                            </button>
                        <% } %>
                    </div>
                </div>
            </div>
        <% } 
        } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <p>Chưa có đơn hàng nào!</p>
                <a href="menusachServlet" class="btn btn-primary">
                    <i class="fas fa-shopping-cart"></i> Mua sắm ngay
                </a>
            </div>
        <% } %>
    </div>
    
    <script>
        // ✅ CẬP NHẬT SỐ LƯỢNG - KHÔNG CÓ CONFIRM, TỰ ĐỘNG KIỂM TRA TỒN KHO
        function capnhatSoLuong(input) {
            const mahd = input.dataset.mahd;
            const masach = input.dataset.masach;
            const tensach = input.dataset.tensach;
            const sl = input.value;
            const tab = '<%= currentTab %>';
            
            if (sl < 1) {
                alert('Số lượng phải lớn hơn 0!');
                location.reload();
                return;
            }
            
            // ✅ GỬI REQUEST KHÔNG CẦN CONFIRM
            window.location.href = 'donhangServlet?action=capnhat&mahd=' + mahd + 
                                   '&ms=' + masach + '&sl=' + sl + '&tab=' + tab;
        }
        
        function xoaSanPham(mahd, ms, tab) {
            if (confirm('Bạn có chắc muốn xóa sản phẩm này khỏi đơn hàng?')) {
                window.location.href = 'donhangServlet?action=xoaSP&mahd=' + mahd + '&ms=' + ms + '&tab=' + tab;
            }
        }
        
        function xoaDonHang(mahd, tab) {
            if (confirm('Bạn có chắc muốn hủy đơn hàng này?')) {
                window.location.href = 'donhangServlet?action=xoa&mahd=' + mahd + '&tab=' + tab;
            }
        }
        
        function xacNhanDonHang(mahd) {
            if (confirm('Xác nhận đặt hàng? Đơn hàng sẽ được chuyển sang trạng thái "Chờ xác nhận" và đợi admin duyệt.')) {
                window.location.href = 'donhangServlet?action=xacnhan&mahd=' + mahd;
            }
        }
        
        function muaLai(mahd) {
            alert('Chức năng mua lại đang phát triển!');
            // TODO: Implement mua lại logic
        }
        
        function danhGia(mahd) {
            alert('Chức năng đánh giá đang phát triển!');
            // TODO: Implement đánh giá logic
        }
    </script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>