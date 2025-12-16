<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký - Hệ thống bán sách</title>
    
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
            padding: 40px 0;
        }
        
        .register-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            max-width: 500px;
            width: 90%;
            animation: slideUp 0.5s ease-out;
            margin: 20px 0;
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
        
        .register-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 40px 30px;
            text-align: center;
            color: white;
        }
        
        .register-header i {
            font-size: 60px;
            margin-bottom: 15px;
            animation: bounce 2s infinite;
        }
        
        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }
        
        .register-header h2 {
            margin: 0;
            font-weight: 600;
            font-size: 28px;
        }
        
        .register-header p {
            margin: 10px 0 0 0;
            opacity: 0.9;
            font-size: 14px;
        }
        
        .register-body {
            padding: 40px 30px;
        }
        
        .form-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
            font-size: 14px;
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
        
        .btn-register {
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
        
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }
        
        .btn-register:active {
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
        
        .login-link {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }
        
        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }
        
        .login-link a:hover {
            color: #764ba2;
        }
        
        .password-strength {
            height: 5px;
            border-radius: 3px;
            margin-top: 8px;
            transition: all 0.3s;
        }
        
        .strength-weak { background: #dc3545; width: 33%; }
        .strength-medium { background: #ffc107; width: 66%; }
        .strength-strong { background: #28a745; width: 100%; }
    </style>
</head>
<body>
    <div class="register-container">
        <!-- Header -->
        <div class="register-header">
            <i class="fas fa-user-plus"></i>
            <h2>Đăng Ký Tài Khoản</h2>
            <p>Tạo tài khoản mới để sử dụng dịch vụ</p>
        </div>
        
        <!-- Body -->
        <div class="register-body">
            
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
            
            <!-- Hiển thị thông báo thành công nếu có -->
            <% 
                String success = (String) request.getAttribute("success");
                Boolean showLoginButton = (Boolean) request.getAttribute("showLoginButton");
                if (success != null) {
            %>
                <div class="alert alert-success d-flex align-items-center" role="alert">
                    <i class="fas fa-check-circle me-2"></i>
                    <div><%= success %></div>
                </div>
                <% if (showLoginButton != null && showLoginButton) { %>
                <div class="text-center mb-3">
                    <div class="d-grid gap-2">
                        <a href="dangnhapServlet?action=logout" class="btn btn-register" style="text-decoration: none;">
                            <i class="fas fa-sign-in-alt me-2"></i>
                            ĐẾN TRANG ĐĂNG NHẬP
                        </a>
                        <a href="dangkiServlet" class="btn btn-outline-secondary" style="text-decoration: none; border-radius: 10px; padding: 14px; font-weight: 600;">
                            <i class="fas fa-user-plus me-2"></i>
                            ĐĂNG KÝ TÀI KHOẢN KHÁC
                        </a>
                    </div>
                </div>
                <% } %>
            <% } %>
            
            <!-- Chỉ hiển thị form khi chưa đăng ký thành công -->
            <% if (success == null || showLoginButton == null || !showLoginButton) { %>
            
            <!-- Form Đăng ký -->
            <form action="dangkyServlet" method="post" id="registerForm">
                
                <!-- Họ và tên -->
                <div class="mb-3">
                    <label for="fullname" class="form-label">
                        <i class="fas fa-id-card me-1"></i> Họ và tên
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-id-card text-muted"></i>
                        </span>
                        <input type="text" 
                               class="form-control" 
                               id="fullname" 
                               name="txtFullname" 
                               placeholder="Nhập họ và tên đầy đủ"
                               value="<%= request.getAttribute("fullname") != null ? request.getAttribute("fullname") : "" %>"
                               required
                               autofocus>
                    </div>
                </div>
                
                <!-- Địa chỉ -->
                <div class="mb-3">
                    <label for="address" class="form-label">
                        <i class="fas fa-map-marker-alt me-1"></i> Địa chỉ
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-map-marker-alt text-muted"></i>
                        </span>
                        <input type="text" 
                               class="form-control" 
                               id="address" 
                               name="txtAddress" 
                               placeholder="Nhập địa chỉ"
                               value="<%= request.getAttribute("address") != null ? request.getAttribute("address") : "" %>"
                               required>
                    </div>
                </div>
                
                <!-- Số điện thoại -->
                <div class="mb-3">
                    <label for="phone" class="form-label">
                        <i class="fas fa-phone me-1"></i> Số điện thoại
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-phone text-muted"></i>
                        </span>
                        <input type="tel" 
                               class="form-control" 
                               id="phone" 
                               name="txtPhone" 
                               placeholder="Nhập số điện thoại"
                               pattern="[0-9]{10,11}"
                               value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : "" %>"
                               required>
                    </div>
                    <small class="text-muted ms-2">Định dạng: 10-11 chữ số</small>
                </div>
                
                <!-- Email -->
                <div class="mb-3">
                    <label for="email" class="form-label">
                        <i class="fas fa-envelope me-1"></i> Email
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-envelope text-muted"></i>
                        </span>
                        <input type="email" 
                               class="form-control" 
                               id="email" 
                               name="txtEmail" 
                               placeholder="Nhập địa chỉ email"
                               value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                               required>
                    </div>
                </div>
                
                <!-- Tên đăng nhập -->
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
                               name="txtUsername" 
                               placeholder="Chọn tên đăng nhập"
                               pattern="[a-zA-Z0-9_]{4,20}"
                               value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                               required>
                    </div>
                    <small class="text-muted ms-2">4-20 ký tự, chỉ gồm chữ cái, số và dấu gạch dưới</small>
                </div>
                
                <!-- Mật khẩu -->
                <div class="mb-3">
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
                               name="txtPassword" 
                               placeholder="Nhập mật khẩu"
                               minlength="6"
                               required>
                    </div>
                    <div id="passwordStrength" class="password-strength"></div>
                    <small class="text-muted ms-2">Tối thiểu 6 ký tự</small>
                </div>
                
                <!-- Nhập lại mật khẩu -->
                <div class="mb-4">
                    <label for="confirmPassword" class="form-label">
                        <i class="fas fa-lock me-1"></i> Nhập lại mật khẩu
                    </label>
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fas fa-lock text-muted"></i>
                        </span>
                        <input type="password" 
                               class="form-control" 
                               id="confirmPassword" 
                               name="txtConfirmPassword" 
                               placeholder="Nhập lại mật khẩu"
                               required>
                    </div>
                    <small id="passwordMatch" class="text-muted ms-2"></small>
                </div>
                
                <!-- Submit Button -->
                <button type="submit" class="btn btn-register">
                    <i class="fas fa-user-plus me-2"></i>
                    ĐĂNG KÝ
                </button>
                
            </form>
            
            <% } // Kết thúc điều kiện hiển thị form %>
            
            <!-- Link đến trang đăng nhập - Luôn hiển thị -->
            <div class="login-link">
                <span class="text-muted">Đã có tài khoản?</span>
                <a href="dangnhapServlet?action=logout">
                    <i class="fas fa-sign-in-alt me-1"></i>Đăng nhập ngay
                </a>
            </div>
            
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JS -->
    <script>
        // Kiểm tra mật khẩu khớp
        const password = document.getElementById('password');
        const confirmPassword = document.getElementById('confirmPassword');
        const passwordMatch = document.getElementById('passwordMatch');
        const passwordStrength = document.getElementById('passwordStrength');
        
        confirmPassword.addEventListener('input', function() {
            if (confirmPassword.value === '') {
                passwordMatch.textContent = '';
                passwordMatch.className = 'text-muted ms-2';
            } else if (password.value === confirmPassword.value) {
                passwordMatch.textContent = '✓ Mật khẩu khớp';
                passwordMatch.className = 'text-success ms-2';
            } else {
                passwordMatch.textContent = '✗ Mật khẩu không khớp';
                passwordMatch.className = 'text-danger ms-2';
            }
        });
        
        // Hiển thị độ mạnh mật khẩu
        password.addEventListener('input', function() {
            const value = password.value;
            const length = value.length;
            
            passwordStrength.className = 'password-strength';
            
            if (length === 0) {
                passwordStrength.style.width = '0%';
            } else if (length < 6) {
                passwordStrength.classList.add('strength-weak');
            } else if (length < 10) {
                passwordStrength.classList.add('strength-medium');
            } else {
                passwordStrength.classList.add('strength-strong');
            }
        });
        
        // Validation form trước khi submit
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            if (password.value !== confirmPassword.value) {
                e.preventDefault();
                alert('Mật khẩu và xác nhận mật khẩu không khớp!');
                confirmPassword.focus();
            }
        });
    </script>
    
</body>
</html>