<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán thành công</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .success-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 50px;
            max-width: 600px;
            text-align: center;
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
        
        .success-icon {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            animation: scaleIn 0.5s ease 0.2s both;
        }
        
        @keyframes scaleIn {
            from {
                transform: scale(0);
            }
            to {
                transform: scale(1);
            }
        }
        
        .success-icon i {
            font-size: 50px;
            color: white;
        }
        
        h1 {
            color: #2ecc71;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .order-info {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 30px;
            margin: 30px 0;
            text-align: left;
        }
        
        .order-info-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .order-info-item:last-child {
            border-bottom: none;
            font-weight: 700;
            font-size: 1.2rem;
            color: #667eea;
        }
        
        .order-info-label {
            color: #666;
        }
        
        .order-info-value {
            font-weight: 600;
            color: #333;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        
        .btn-action {
            padding: 15px 30px;
            border-radius: 10px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
        }
        
        .btn-primary-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
            color: white;
        }
        
        .btn-secondary-custom {
            background: #6c757d;
            color: white;
        }
        
        .btn-secondary-custom:hover {
            background: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(108, 117, 125, 0.3);
            color: white;
        }
        
        .note {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border-left: 4px solid #667eea;
            padding: 15px;
            border-radius: 8px;
            margin-top: 20px;
            font-size: 0.9rem;
            color: #666;
            text-align: left;
        }
    </style>
</head>
<body>
    <%
        Long maHoaDon = (Long) request.getAttribute("maHoaDon");
        String hoten = (String) request.getAttribute("hoten");
        String tendn = (String) request.getAttribute("tendn");
        Long tongTien = (Long) request.getAttribute("tongTien");
        
        if (maHoaDon == null) {
            response.sendRedirect("giohangServlet");
            return;
        }
    %>

    <div class="success-container">
        <div class="success-icon">
            <i class="fas fa-check"></i>
        </div>
        
        <h1>Đặt Hàng Thành Công!</h1>
        <p class="text-muted">Cảm ơn bạn đã mua hàng tại BookStore Online</p>
        
        <div class="order-info">
            <div class="order-info-item">
                <span class="order-info-label">
                    <i class="fas fa-hashtag me-2"></i>Mã hóa đơn:
                </span>
                <span class="order-info-value">#<%= maHoaDon %></span>
            </div>
            
            <div class="order-info-item">
                <span class="order-info-label">
                    <i class="fas fa-user me-2"></i>Khách hàng:
                </span>
                <span class="order-info-value"><%= hoten %></span>
            </div>
            
            <div class="order-info-item">
                <span class="order-info-label">
                    <i class="fas fa-user-tag me-2"></i>Tài khoản:
                </span>
                <span class="order-info-value"><%= tendn %></span>
            </div>
            
            <div class="order-info-item">
                <span class="order-info-label">
                    <i class="fas fa-calendar-alt me-2"></i>Ngày đặt:
                </span>
                <span class="order-info-value">
                    <%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(new java.util.Date()) %>
                </span>
            </div>
            
            <div class="order-info-item">
                <span class="order-info-label">
                    <i class="fas fa-money-bill-wave me-2"></i>Tổng tiền:
                </span>
                <span class="order-info-value" style="color: #dc3545;">
                    <%= String.format("%,d", tongTien) %> ₫
                </span>
            </div>
        </div>
        
        <div class="note">
            <i class="fas fa-info-circle me-2"></i>
            <strong>Lưu ý:</strong> Đơn hàng của bạn đang được xử lý. 
            Chúng tôi sẽ liên hệ với bạn sớm nhất để xác nhận đơn hàng.
        </div>
        
        <div class="action-buttons">
            <a href="menusachServlet" class="btn-action btn-primary-custom">
                <i class="fas fa-shopping-bag me-2"></i>
                Tiếp tục mua sắm
            </a>
            <a href="trangchuServlet" class="btn-action btn-secondary-custom">
                <i class="fas fa-home me-2"></i>
                Về trang chủ
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>