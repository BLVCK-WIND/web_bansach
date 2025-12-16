<%@page import="Model.loai"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sửa Loại Sách - Admin</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .form-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            width: 100%;
            max-width: 600px;
            animation: slideUp 0.5s ease-out;
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .form-header {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .form-header i {
            font-size: 50px;
            margin-bottom: 15px;
        }
        
        .form-header h2 {
            margin: 0;
            font-weight: 700;
            font-size: 26px;
        }
        
        .form-body {
            padding: 40px;
        }
        
        .form-label {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 8px;
        }
        
        .form-control {
            border-radius: 10px;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            transition: all 0.3s;
        }
        
        .form-control:focus {
            border-color: #3498db;
            box-shadow: 0 0 0 0.2rem rgba(52, 152, 219, 0.25);
        }
        
        .form-control:disabled {
            background: #ecf0f1;
            cursor: not-allowed;
        }
        
        .btn-submit {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            border: none;
            color: white;
            font-weight: 600;
            padding: 15px;
            border-radius: 10px;
            transition: all 0.3s;
            width: 100%;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(52, 152, 219, 0.4);
        }
        
        .btn-back {
            background: #95a5a6;
            border: none;
            color: white;
            font-weight: 600;
            padding: 15px;
            border-radius: 10px;
            transition: all 0.3s;
            width: 100%;
            text-decoration: none;
            display: block;
            text-align: center;
        }
        
        .btn-back:hover {
            background: #7f8c8d;
            transform: translateY(-2px);
            color: white;
        }
        
        .alert {
            border-radius: 10px;
            border: none;
        }
        
        .badge-maloai {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            display: inline-block;
        }
    </style>
</head>
<body>

    <div class="form-container">
        <div class="form-header">
            <i class="fas fa-edit"></i>
            <h2>Sửa Thông Tin Loại Sách</h2>
        </div>
        
        <div class="form-body">
            <% 
            String error = (String) request.getAttribute("error");
            loai l = (loai) request.getAttribute("loai");
            
            if (l == null) {
                response.sendRedirect("adminLoaiServlet");
                return;
            }
            
            if (error != null) { 
            %>
                <div class="alert alert-danger" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <%= error %>
                </div>
            <% } %>
            
            <form action="loaiAdminServlet" method="post">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="maloai" value="<%= l.getMaLoai() %>">
                
                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-key me-1"></i> Mã Loại
                    </label>
                    <div class="text-center mb-3">
                        <span class="badge-maloai"><%= l.getMaLoai() %></span>
                    </div>
                    <small class="text-muted">
                        <i class="fas fa-info-circle me-1"></i>
                        Mã loại không thể thay đổi
                    </small>
                </div>
                
                <div class="mb-4">
                    <label class="form-label">
                        <i class="fas fa-tag me-1"></i> Tên Loại
                    </label>
                    <input type="text" class="form-control" name="tenloai" 
                           placeholder="Nhập tên loại mới" 
                           value="<%= l.getTenLoai() %>" 
                           required
                           maxlength="100"
                           autofocus>
                    <small class="text-muted">
                        <i class="fas fa-lightbulb me-1"></i>
                        Các sách thuộc loại này vẫn giữ nguyên
                    </small>
                </div>
                
                <button type="submit" class="btn btn-submit mb-3">
                    <i class="fas fa-save me-2"></i> Cập Nhật
                </button>
                
                <a href="loaiAdminServlet" class="btn btn-back">
                    <i class="fas fa-arrow-left me-2"></i> Quay Lại
                </a>
            </form>
        </div>
    </div>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>