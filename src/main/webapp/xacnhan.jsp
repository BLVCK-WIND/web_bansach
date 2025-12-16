<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.giohangbo, Model.giohang" %>
<%
    String hoten = (String) request.getAttribute("hoten");
    String tendn = (String) request.getAttribute("tendn");
    Long tongTien = (Long) request.getAttribute("tongTien");
    giohangbo gh = (giohangbo) request.getAttribute("gh");
    
    // Lấy thông báo lỗi/cảnh báo
    String error = (String) request.getAttribute("error");
    String warning = (String) request.getAttribute("warning");
    Boolean autoAdjusted = (Boolean) request.getAttribute("autoAdjusted");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xác nhận đơn hàng</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .container-custom {
            max-width: 900px;
            margin: 0 auto;
        }
        
        .confirm-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 40px;
            margin-bottom: 30px;
            animation: slideUp 0.5s ease;
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .page-title {
            text-align: center;
            color: #667eea;
            font-weight: 700;
            margin-bottom: 30px;
            font-size: 2rem;
        }
        
        .page-title i {
            margin-right: 15px;
        }
        
        /* ✅ ALERT STYLES */
        .alert-custom {
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            border-left: 5px solid;
            animation: fadeIn 0.5s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .alert-error {
            background: linear-gradient(135deg, rgba(220, 53, 69, 0.1) 0%, rgba(255, 107, 107, 0.1) 100%);
            border-left-color: #dc3545;
            color: #721c24;
        }
        
        .alert-warning-custom {
            background: linear-gradient(135deg, rgba(255, 193, 7, 0.1) 0%, rgba(255, 214, 91, 0.1) 100%);
            border-left-color: #ffc107;
            color: #856404;
        }
        
        .alert-custom i {
            font-size: 24px;
            margin-right: 15px;
            vertical-align: middle;
        }
        
        .alert-custom strong {
            font-size: 18px;
        }
        
        .alert-content {
            margin-top: 10px;
            line-height: 1.8;
            font-size: 15px;
        }
        
        .info-section {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
        }
        
        .info-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .info-item:last-child {
            border-bottom: none;
        }
        
        .info-label {
            color: #666;
            font-weight: 500;
        }
        
        .info-value {
            font-weight: 600;
            color: #333;
        }
        
        .product-table {
            width: 100%;
            margin-bottom: 30px;
        }
        
        .product-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .product-table th {
            padding: 15px;
            text-align: center;
            font-weight: 600;
        }
        
        .product-table td {
            padding: 15px;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .product-img {
            width: 60px;
            height: 75px;
            object-fit: cover;
            border-radius: 8px;
        }
        
        .product-name {
            font-weight: 600;
            color: #333;
        }
        
        .product-price {
            color: #667eea;
            font-weight: 600;
        }
        
        /* Highlight sản phẩm đã điều chỉnh */
        .adjusted-row {
            background: linear-gradient(135deg, rgba(255, 193, 7, 0.1) 0%, rgba(255, 214, 91, 0.1) 100%);
            animation: pulse 1s ease-in-out 3;
        }
        
        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.02); }
        }
        
        .total-section {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
        }
        
        .total-item {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            font-size: 1.5rem;
            font-weight: 700;
            color: #333;
        }
        
        .total-amount {
            background: linear-gradient(135deg, #dc3545 0%, #ff6b6b 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
        }
        
        .btn-action {
            padding: 18px 40px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1.1rem;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-confirm {
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
            color: white;
            box-shadow: 0 5px 15px rgba(46, 204, 113, 0.3);
        }
        
        .btn-confirm:hover {
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(46, 204, 113, 0.5);
        }
        
        .btn-back {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        
        .btn-back:hover {
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.5);
        }
        
        .note {
            background: #fff3cd;
            border-left: 4px solid #ffc107;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            color: #856404;
        }
        
        .note i {
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <div class="container-custom">
        <div class="confirm-card">
            <h1 class="page-title">
                <i class="fas fa-clipboard-check"></i>
                Xác nhận đơn hàng
            </h1>
            
            <!-- ✅ HIỂN THỊ THÔNG BÁO LỖI (ĐỎ) -->
            <% if (error != null) { %>
                <div class="alert-custom alert-error">
                    <div>
                        <i class="fas fa-exclamation-triangle"></i>
                        <strong>Đã tự động điều chỉnh số lượng!</strong>
                    </div>
                    <div class="alert-content">
                        <%= error %>
                    </div>
                    <div style="margin-top: 15px; font-weight: 600;">
                        <i class="fas fa-info-circle"></i> 
                        Vui lòng kiểm tra lại số lượng và bấm "Xác nhận thanh toán" để tiếp tục.
                    </div>
                </div>
            <% } %>
            
            <!-- ✅ HIỂN THỊ CẢNH BÁO (VÀNG) - Khi vừa vào trang -->
            <% if (warning != null) { %>
                <div class="alert-custom alert-warning-custom">
                    <div>
                        <i class="fas fa-exclamation-circle"></i>
                        <strong>Lưu ý về số lượng!</strong>
                    </div>
                    <div class="alert-content">
                        <%= warning %>
                    </div>
                    <div style="margin-top: 15px; font-weight: 600;">
                        <i class="fas fa-check-circle"></i> 
                        Số lượng đã được tự động điều chỉnh. Vui lòng kiểm tra trước khi xác nhận.
                    </div>
                </div>
            <% } %>
            
            <!-- Thông tin khách hàng -->
            <div class="info-section">
                <h4 class="mb-3">
                    <i class="fas fa-user me-2"></i>
                    Thông tin khách hàng
                </h4>
                <div class="info-item">
                    <span class="info-label">Họ tên:</span>
                    <span class="info-value"><%= hoten %></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Tài khoản:</span>
                    <span class="info-value"><%= tendn %></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Ngày đặt:</span>
                    <span class="info-value">
                        <%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(new java.util.Date()) %>
                    </span>
                </div>
            </div>
            
            <!-- Danh sách sản phẩm -->
            <h4 class="mb-3">
                <i class="fas fa-list me-2"></i>
                Sản phẩm đã chọn
            </h4>
            
            <table class="product-table table">
                <thead>
                    <tr>
                        <th>Ảnh</th>
                        <th>Tên sách</th>
                        <th>Giá</th>
                        <th>Số lượng</th>
                        <th>Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    if (gh != null && gh.getds() != null) {
                        for (giohang g : gh.getds()) {
                            if (g.isChecked()) {
                    %>
                        <tr>
                            <td>
                                <img src="<%= g.getAnh() %>" 
                                     class="product-img" 
                                     alt="<%= g.getTensach() %>">
                            </td>
                            <td>
                                <div class="product-name"><%= g.getTensach() %></div>
                            </td>
                            <td>
                                <div class="product-price">
                                    <%= String.format("%,d", g.getGia()) %> ₫
                                </div>
                            </td>
                            <td>
                                <strong><%= g.getSoluong() %></strong>
                            </td>
                            <td>
                                <strong><%= String.format("%,d", g.getThanhtien()) %> ₫</strong>
                            </td>
                        </tr>
                    <%
                            }
                        }
                    }
                    %>
                </tbody>
            </table>
            
            <!-- Tổng tiền -->
            <div class="total-section">
                <div class="total-item">
                    <span>
                        <i class="fas fa-money-bill-wave me-2"></i>
                        Tổng tiền:
                    </span>
                    <span class="total-amount"><%= String.format("%,d", tongTien) %> ₫</span>
                </div>
            </div>
            
            <!-- Lưu ý -->
            <div class="note">
                <i class="fas fa-info-circle"></i>
                <strong>Lưu ý:</strong> Vui lòng kiểm tra kỹ thông tin trước khi xác nhận. 
                Nếu chọn "Quay về", đơn hàng sẽ được lưu tạm để bạn xác nhận sau.
            </div>
            
            <!-- Nút hành động -->
            <div class="action-buttons">
                <form action="xacnhanServlet" method="post" style="display: inline;">
                    <input type="hidden" name="action" value="xacnhan">
                    <button type="submit" class="btn-action btn-confirm">
                        <i class="fas fa-check-circle me-2"></i>
                        Xác nhận thanh toán
                    </button>
                </form>
                
                <form action="xacnhanServlet" method="post" style="display: inline;">
                    <input type="hidden" name="action" value="quayve">
                    <button type="submit" class="btn-action btn-back">
                        <i class="fas fa-arrow-left me-2"></i>
                        Quay về & Lưu đơn
                    </button>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>