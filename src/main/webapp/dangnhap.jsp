<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Hệ thống bán sách</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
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
        
        .login-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            max-width: 400px;
            width: 90%;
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
        
        .login-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 40px 30px;
            text-align: center;
            color: white;
        }
        
        .login-header i {
            font-size: 60px;
            margin-bottom: 15px;
            animation: bounce 2s infinite;
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }
        
        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }
        
        .login-header h2 {
            margin: 0;
            font-weight: 600;
            font-size: 28px;
        }
        
        .login-header p {
            margin: 10px 0 0 0;
            opacity: 0.9;
            font-size: 14px;
        }
        
        .login-body {
            padding: 40px 30px;
        }
        
        .form-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }
        
        .form-control {
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            padding: 12px 15px;
            font-size: 15px;
            transition: all 0.3s;
        }
        
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        
        .input-group-text {
            background: white;
            border: 2px solid #e0e0e0;
            border-right: none;
            border-radius: 10px 0 0 10px;
        }
        
        .input-group .form-control {
            border-left: none;
            border-radius: 0 10px 10px 0;
        }
        
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            padding: 14px;
            font-size: 16px;
            font-weight: 600;
            color: white;
            width: 100%;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }
        
        .btn-login:active {
            transform: translateY(0);
        }
        
        .alert {
            border-radius: 10px;
            border: none;
            animation: shake 0.5s;
        }
        
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-10px); }
            75% { transform: translateX(10px); }
        }
        
        .demo-info {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 15px;
            margin-top: 20px;
            font-size: 13px;
        }
        
        .demo-info strong {
            color: #667eea;
        }
    </style>
</head>
<body>
	<%
	    Integer loginAttempts = (Integer) session.getAttribute("loginAttempts");
	    if (loginAttempts == null) {
	        loginAttempts = 0;
	    }
	%>

    <div class="login-container">
        <!-- Header -->
        <div class="login-header">
            <i class="fas fa-book-reader"></i>
            <h2>Đăng Nhập</h2>
            <p>Hệ thống quản lý bán sách online</p>
        </div>
        
        <!-- Body -->
        <div class="login-body">
            
            <!-- Hiển thị thông báo lỗi nếu có -->
            <% 
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>
                <div class="alert alert-danger d-flex align-items-center" role="alert">
                    <i class="fas fa-exclamation-circle me-2"></i>
                    <div><%= error %></div>
                </div>
            <% } %>
            
            <!-- Form đăng nhập -->
            <form action="dangnhapServlet" method="post">
                
                <!-- Username -->
                <div class="mb-3">
                    <label for="username" class="form-label">
                        <i class="fas fa-user me-1"></i> Tên đăng nhập
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-user text-muted"></i>
                        </span>
                        <input type="text" 
                               class="form-control" 
                               id="username" 
                               name="txtun" 
                               placeholder="Nhập tên đăng nhập"
                               value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                               required
                               autofocus>
                    </div>
                </div>
                
                <!-- Password -->
                <div class="mb-4">
                    <label for="password" class="form-label">
                        <i class="fas fa-lock me-1"></i> Mật khẩu
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-lock text-muted"></i>
                        </span>
                        <input type="password" 
                               class="form-control" 
                               id="password" 
                               name="txtpass" 
                               placeholder="Nhập mật khẩu"
                               required>
                    </div>
                </div>
				<!-- Captcha -->
				<%
				if (loginAttempts >= 3) {
				%>
				<div class="mb-4">
					<label for="captcha" class="form-label"> <i
						class="fas fa-robot me-1"></i> Mã Xác Thực (CAPTCHA)
					</label>
					<div class="input-group">
						<img src="simpleCaptcha.jpg" alt="Mã CAPTCHA"
							class="img-fluid me-2"
							style="border-radius: 10px; border: 1px solid #e0e0e0; cursor: pointer;"
							onclick="this.src='simpleCaptcha.jpg?' + new Date().getTime();">
						<input type="text" class="form-control captcha" id="captcha"
							name="txtCaptcha" placeholder="Nhập mã" required>
					</div>
					<small class="form-text text-muted">Nhấn vào ảnh để đổi mã
						khác.</small>
				</div>
				<%
				}
				%>

				<!-- Submit Button -->
                <button type="submit" class="btn btn-login">
                    <i class="fas fa-sign-in-alt me-2"></i>
                    ĐĂNG NHẬP
                </button>
                
            </form>
            
            <div class="login-link">
                <span class="text-muted">Bạn chưa có tài khoản?</span>
                <a href="dangkyServlet">
                    <i class="fas fa-sign-in-alt me-1"></i>Đăng ký ngay
                </a>
            </div>
            <!-- Demo Info -->
          <!--  <div class="demo-info">
                <i class="fas fa-info-circle me-1"></i>
                <strong>Thông tin demo:</strong><br>
                Username: <strong>DuyPhong</strong><br>
                Password: <strong>123</strong>
            </div>-->
            
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
</body>
</html>