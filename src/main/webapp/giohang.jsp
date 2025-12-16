<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.giohangbo, Model.giohang" %>
<%@ page import="java.util.*" %>
<%
    giohangbo gh = (giohangbo) session.getAttribute("gh");
    if (gh == null) {
        gh = new giohangbo();
        session.setAttribute("gh", gh);
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - BookStore Online</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            background: #f5f7fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        
        .navbar-brand {
            font-weight: 700;
            font-size: 24px;
        }
        
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 0;
            margin-bottom: 40px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        
        .page-header h2 {
            font-weight: 700;
            margin: 0;
        }
        
        .cart-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin-bottom: 30px;
            transition: transform 0.3s;
        }
        
        .cart-container:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        }
        
        .select-all-section {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }
        
        .select-all-label {
            font-weight: 600;
            color: #667eea;
            cursor: pointer;
            margin: 0;
        }
        
        .form-check-input:checked {
            background-color: #667eea;
            border-color: #667eea;
        }
        
        .cart-table {
            margin: 0;
        }
        
        .cart-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .cart-table thead th {
            padding: 15px;
            font-weight: 600;
            border: none;
            text-align: center;
            vertical-align: middle;
        }
        
        .cart-table thead th:first-child {
            border-radius: 10px 0 0 0;
        }
        
        .cart-table thead th:last-child {
            border-radius: 0 10px 0 0;
        }
        
        .cart-table tbody td {
            padding: 20px 15px;
            vertical-align: middle;
            text-align: center;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .cart-table tbody tr {
            transition: all 0.3s;
        }
        
        .cart-table tbody tr:hover {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.05) 0%, rgba(118, 75, 162, 0.05) 100%);
            transform: scale(1.01);
        }
        
        .cart-table tbody tr.unchecked {
            opacity: 0.5;
            background: #f8f9fa;
        }
        
        .product-img {
            width: 80px;
            height: 100px;
            object-fit: cover;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
        }
        
        .product-img:hover {
            transform: scale(1.1);
        }
        
        .product-name {
            font-weight: 600;
            color: #333;
            font-size: 1rem;
        }
        
        .product-price {
            color: #667eea;
            font-weight: 600;
            font-size: 1rem;
        }
        
        .quantity-form {
            display: inline-flex;
            gap: 8px;
            align-items: center;
        }
        
        .quantity-input {
            width: 70px;
            text-align: center;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            padding: 8px;
            font-weight: 600;
            transition: border-color 0.3s;
        }
        
        .quantity-input:focus {
            border-color: #667eea;
            outline: none;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .btn-update {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 8px;
            transition: all 0.3s;
            font-size: 14px;
        }
        
        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .btn-delete {
            background: #dc3545;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 8px;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-delete:hover {
            background: #c82333;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(220, 53, 69, 0.4);
        }
        
        .total-price {
            color: #dc3545;
            font-weight: 700;
            font-size: 1.1rem;
        }
        
        .action-bar {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border-radius: 15px;
            padding: 25px;
            margin-top: 30px;
        }
        
        .action-btn {
            padding: 12px 25px;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s;
            border: none;
            margin: 5px;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-continue {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-continue:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .btn-delete-selected {
            background: #dc3545;
            color: white;
        }
        
        .btn-delete-selected:hover {
            color: white;
            background: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(220, 53, 69, 0.4);
        }
        
        .btn-delete-all {
            background: #6c757d;
            color: white;
        }
        
        .btn-delete-all:hover {
            color: white;
            background: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(108, 117, 125, 0.4);
        }
        
        .summary-box {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 30px;
            position: sticky;
            top: 20px;
        }
        
        .summary-box h4 {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-weight: 700;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .summary-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            color: #666;
            font-size: 1rem;
        }
        
        .summary-item strong {
            color: #333;
        }
        
        .summary-total {
            display: flex;
            justify-content: space-between;
            padding: 20px 0;
            margin-top: 15px;
            border-top: 2px solid #f0f0f0;
            font-size: 1.4rem;
            font-weight: 700;
        }
        
        .summary-total .amount {
            background: linear-gradient(135deg, #dc3545 0%, #ff6b6b 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .btn-checkout {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 18px;
            border-radius: 12px;
            font-size: 1.2rem;
            font-weight: 700;
            width: 100%;
            transition: all 0.3s;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        
        .btn-checkout:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.5);
        }
        
        .btn-checkout:disabled {
            background: #ccc;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        
        .empty-cart {
            text-align: center;
            padding: 80px 20px;
        }
        
        .empty-cart i {
            font-size: 100px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 20px;
        }
        
        .empty-cart h3 {
            color: #333;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .empty-cart p {
            color: #666;
            margin-bottom: 30px;
        }
        
        .empty-cart .btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 40px;
            border-radius: 12px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
        }
        
        .empty-cart .btn:hover {
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .alert-info {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border: 1px solid #667eea;
            color: #667eea;
            border-radius: 10px;
            font-size: 0.9rem;
        }
        
        .form-check-input {
            width: 20px;
            height: 20px;
            cursor: pointer;
        }
    </style>
</head>
<body>

    <!-- Navbar với dropdown -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="trangchuServlet">
                <i class="fas fa-book-reader me-2"></i>
                BookStore Online
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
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
                        <a class="nav-link active" href="giohangServlet">
                            <i class="fas fa-shopping-cart me-1"></i> Giỏ hàng
                        </a>
                    </li>
                    <li class="nav-item">
                        <%
                        boolean isLoggedIn = (boolean) request.getAttribute("isLoggedIn");
                        String un = (String) request.getAttribute("username");
                        String ht = (String) request.getAttribute("hoten");
                        
                        if (isLoggedIn){
                        %>
                            <!-- Dropdown khi đã đăng nhập -->
                            <div class="dropdown user-dropdown">
                                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    <i class="fas fa-user-circle me-1"></i>
                                    <strong><%=ht %></strong>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <li>
                                        <a class="dropdown-item" href="donhangServlet">
                                            <i class="fas fa-shopping-bag"></i>
                                            Đơn hàng của tôi
                                        </a>
                                    </li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li>
                                        <a class="dropdown-item text-danger" href="#" onclick="logout(); return false;">
                                            <i class="fas fa-sign-out-alt"></i>
                                            Đăng xuất
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        <%
                        } else { %>
                            <a class="nav-link" href="dangnhapServlet">
                                <i class="fas fa-sign-in-alt me-1"></i>
                                Đăng nhập
                            </a>
                        <% } %>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Page Header -->
    <div class="page-header">
        <div class="container">
            <h2>
                <i class="fas fa-shopping-cart me-3"></i>
                Giỏ hàng của bạn
            </h2>
        </div>
    </div>

    <div class="container mb-5">
		    <% 
		    String errorMsg = (String) session.getAttribute("error");
		    if (errorMsg != null) {
		%>
		    <div class="alert alert-danger alert-dismissible fade show" role="alert" 
		         style="border-radius: 10px; box-shadow: 0 4px 10px rgba(220, 53, 69, 0.2);">
		        <i class="fas fa-exclamation-triangle me-2"></i>
		        <strong>Cảnh báo!</strong> <%= errorMsg %>
		        <button type="button" class="btn-close" data-bs-dismiss="alert" 
		                onclick="<%= "session.removeAttribute(\"error\")" %>"></button>
		    </div>
		<%
		        session.removeAttribute("error"); // Xóa sau khi hiển thị
		    }
		%>
        <% if (gh.getds() == null || gh.getds().isEmpty()) { %>
            <!-- Giỏ hàng trống -->
            <div class="cart-container">
                <div class="empty-cart">
                    <i class="fas fa-shopping-cart"></i>
                    <h3>Giỏ hàng trống</h3>
                    <p>Hãy thêm sản phẩm vào giỏ hàng để tiếp tục mua sắm</p>
                    <a href="menusachServlet" class="btn">
                        <i class="fas fa-book me-2"></i>
                        Mua sắm ngay
                    </a>
                </div>
            </div>
        <% } else { %>
            <!-- Giỏ hàng có sản phẩm -->
            <div class="row">
                <!-- Cột trái: Danh sách sản phẩm -->
                <div class="col-lg-8">
                    <div class="cart-container">
                        
                        <!-- Chọn tất cả -->
                        <div class="select-all-section">
                            <div class="form-check">
                                <% 
                                    boolean allChecked = true;
                                    for (giohang g : gh.getds()) {
                                        if (!g.isChecked()) {
                                            allChecked = false;
                                            break;
                                        }
                                    }
                                %>
                                <input class="form-check-input" 
                                       type="checkbox" 
                                       id="selectAll" 
                                       <%= allChecked ? "checked" : "" %>>
                                <label class="form-check-label select-all-label" for="selectAll">
                                    <i class="fas fa-check-double me-2"></i>
                                    Chọn tất cả (<%= gh.getds().size() %> sản phẩm)
                                </label>
                            </div>
                        </div>
                        
                        <!-- Bảng sản phẩm -->
                        <table class="cart-table table">
                            <thead>
                                <tr>
                                    <th style="width: 5%;"></th>
                                    <th style="width: 15%;">Ảnh</th>
                                    <th style="width: 25%;">Tên sách</th>
                                    <th style="width: 15%;">Giá</th>
                                    <th style="width: 20%;">Số lượng</th>
                                    <th style="width: 15%;">Thành tiền</th>
                                    <th style="width: 5%;"></th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (giohang g : gh.getds()) { %>
                                    <tr class="<%= !g.isChecked() ? "unchecked" : "" %>">
                                        <!-- Checkbox -->
                                        <td>
                                            <input class="form-check-input checkItem" 
                                                   type="checkbox" 
                                                   data-ms="<%= g.getMasach() %>" 
                                                   <%= g.isChecked() ? "checked" : "" %>>
                                        </td>
                                        
                                        <!-- Ảnh -->
                                        <td>
                                            <img src="<%= g.getAnh() %>" 
                                                 class="product-img" 
                                                 alt="<%= g.getTensach() %>">
                                        </td>
                                        
                                        <!-- Tên sách -->
                                        <td>
                                            <div class="product-name"><%= g.getTensach() %></div>
                                        </td>
                                        
                                        <!-- Giá -->
                                        <td>
                                            <div class="product-price">
                                                <%= String.format("%,d", g.getGia()) %> ₫
                                            </div>
                                        </td>
                                        
                                        <!-- Số lượng -->
                                        <td>
                                            <form action="giohangServlet" method="get" class="quantity-form">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="ms" value="<%= g.getMasach() %>">
                                                <input type="number" 
                                                       name="sl" 
                                                       value="<%= g.getSoluong() %>" 
                                                       min="1" 
                                                       class="quantity-input"
                                                       onchange="this.form.submit()">
                                                <button type="submit" class="btn-update">
                                                    <i class="fas fa-sync-alt"></i>
                                                </button>
                                            </form>
                                        </td>
                                        
                                        <!-- Thành tiền -->
                                        <td>
                                            <div class="total-price">
                                                <%= String.format("%,d", g.getThanhtien()) %> ₫
                                            </div>
                                        </td>
                                        
                                        <!-- Xóa -->
                                        <td>
                                            <a href="giohangServlet?action=xoa&ms=<%= g.getMasach() %>" 
                                               class="btn-delete"
                                               onclick="return confirm('Xóa sản phẩm này?')">
                                                <i class="fas fa-trash-alt"></i>
                                            </a>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                        
                    </div>
                    
                    <!-- Action Bar -->
                    <div class="action-bar">
                        <div class="d-flex flex-wrap justify-content-between align-items-center">
                            <div>
                                <a href="menusachServlet" class="action-btn btn-continue">
                                    <i class="fas fa-arrow-left me-2"></i>
                                    Tiếp tục mua sắm
                                </a>
                            </div>
                            <div>
                                <% if (gh.hasCheckedItems()) { %>
                                    <a href="giohangServlet?action=xoaDaChon" 
                                       class="action-btn btn-delete-selected"
                                       onclick="return confirm('Xóa tất cả sản phẩm đã chọn?')">
                                        <i class="fas fa-check-square me-2"></i>
                                        Xóa đã chọn
                                    </a>
                                <% } %>
                                <a href="giohangServlet?action=xoaAll" 
                                   class="action-btn btn-delete-all"
                                   onclick="return confirm('Xóa toàn bộ giỏ hàng?')">
                                    <i class="fas fa-trash me-2"></i>
                                    Xóa tất cả
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Cột phải: Tổng kết -->
                <div class="col-lg-4">
                    <div class="summary-box">
                        <h4>
                            <i class="fas fa-file-invoice me-2"></i>
                            Thông tin đơn hàng
                        </h4>
                        
                        <div class="summary-item">
                            <span><i class="fas fa-layer-group me-2"></i>Tổng sản phẩm:</span>
                            <strong><%= gh.getds().size() %></strong>
                        </div>
                        
                        <div class="summary-item">
                            <span><i class="fas fa-check-circle me-2"></i>Đã chọn:</span>
                            <strong style="color: #667eea;">
                                <% 
                                    int soLuongDaChon = 0;
                                    for (giohang g : gh.getds()) {
                                        if (g.isChecked()) soLuongDaChon++;
                                    }
                                %>
                                <%= soLuongDaChon %>
                            </strong>
                        </div>
                        
                        <div class="summary-total">
                            <span><i class="fas fa-money-bill-wave me-2"></i>Tổng tiền:</span>
                            <span class="amount"><%= String.format("%,d", gh.tongTienChecked()) %> ₫</span>
                        </div>
                        
                        <% if (gh.hasCheckedItems()) { %>
                            <button class="btn-checkout" onclick="checkout()">
                                <i class="fas fa-shopping-bag me-2"></i>
                                Mua ngay (<%= soLuongDaChon %>)
                            </button>
                        <% } else { %>
                            <button class="btn-checkout" disabled>
                                <i class="fas fa-info-circle me-2"></i>
                                Vui lòng chọn sản phẩm
                            </button>
                        <% } %>
                        
                        <div class="alert alert-info mt-3 mb-0">
                            <i class="fas fa-info-circle me-2"></i>
                            Chỉ mua các sản phẩm đã chọn
                        </div>
                    </div>
                </div>
            </div>
        <% } %>
    </div>
        <!-- Footer -->
    <footer class="bg-dark text-white text-center py-4">
        <div class="container">
            <p class="mb-0">
                <i class="fas fa-copyright me-1"></i>
                2024 BookStore Online. All rights reserved.
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Chọn tất cả
        document.getElementById('selectAll')?.addEventListener('change', function() {
            const checked = this.checked;
            document.querySelectorAll('.checkItem').forEach(cb => {
                cb.checked = checked;
                const url = 'giohangServlet?action=toggleCheck&ms=' + cb.dataset.ms + '&checked=' + checked;
                fetch(url);
            });
            setTimeout(() => location.reload(), 300);
        });

        // Chọn từng sản phẩm
        document.querySelectorAll('.checkItem').forEach(cb => {
            cb.addEventListener('change', function() {
                const url = 'giohangServlet?action=toggleCheck&ms=' + this.dataset.ms + '&checked=' + this.checked;
                fetch(url);
                setTimeout(() => location.reload(), 300);
            });
        });
        
        // Mua ngay - chuyển sang trang xác nhận
        function checkout() {
            if (confirm('Xác nhận tiếp tục đặt hàng?')) {
                window.location.href = 'xacnhanServlet';
            }
        }
        function logout() {
            if (confirm('Bạn có chắc muốn đăng xuất?')) {
                window.location.href = 'dangnhapServlet?action=logout';
            }
        }
    </script>
</body>
</html>