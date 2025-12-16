<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - Hệ thống bán sách</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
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
        
        
        .welcome-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
            margin-bottom: 40px;
        }
        
        .welcome-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .welcome-card h1 {
            font-size: 42px;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .welcome-card p {
            font-size: 18px;
            opacity: 0.9;
        }
        
        .stats-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            margin-bottom: 30px;
        }
        
        .stats-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
        }
        
        .stats-card .icon {
            font-size: 48px;
            margin-bottom: 15px;
        }
        
        .stats-card h3 {
            font-size: 36px;
            font-weight: 700;
            margin: 10px 0;
        }
        
        .stats-card p {
            color: #6c757d;
            margin: 0;
        }
        
        .card-blue { color: #667eea; }
        .card-green { color: #2ecc71; }
        .card-orange { color: #f39c12; }
        .card-red { color: #e74c3c; }
        
        .action-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 15px 30px;
            border-radius: 10px;
            font-weight: 600;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .action-btn-login {
            background: linear-gradient(135deg, #ffc107 0%, #ff9800 100%);
            border: none;
            color: white;
            padding: 15px 30px;
            border-radius: 10px;
            font-weight: 600;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .btn-logout {
            background: #dc3545;
            border: none;
        }
        
        .btn-logout:hover {
            background: #c82333;
            box-shadow: 0 10px 25px rgba(220, 53, 69, 0.4);
        }
        a{
        text-decoration: none;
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
                        <a class="nav-link active" href="trangchuServlet">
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
                        }
                        else {
                        %>
                            <a class="nav-link" href="dangnhapServlet">
                                <i class="fas fa-sign-in-alt me-1"></i>
                                Đăng nhập
                            </a>
                        <%
                        }
                        %>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Welcome Section -->
    <div class="welcome-section">
        <div class="container">
            <div class="welcome-card text-center">
                <h1>
                    <i class="fas fa-hand-sparkles me-3"></i>
                    <%
                    if (isLoggedIn) {
                    %>
                    Xin chào, <%=ht%>!
                    <%
                    } else {
                    %>
                    Xin chào!
                    <%
                    }
                    %>
                </h1>
                <p>
                    <%
                    if (isLoggedIn) {
                    %>
                    Chào mừng bạn quay lại với hệ thống!
                    <%
                    } else {
                    %>
                    Vui lòng đăng nhập để trải nghiệm đầy đủ tính năng!
                    <%
                    }
                    %>
                </p>
                <p class="mt-3">
                    <i class="far fa-clock me-2"></i>
                    <%= new java.text.SimpleDateFormat("EEEE, dd/MM/yyyy - HH:mm:ss").format(new java.util.Date()) %>
                </p>
            </div>
        </div>
    </div>

    <!-- Stats Section -->
    <div class="container mb-5">
        <div class="row">
            
            <!-- Sách có sẵn -->
            <div class="col-md-6">
                <a href="menusachServlet">
                <div class="stats-card text-center card-blue">
                    <i class="fa-solid fa-book icon"></i>
                    <h3>1,234</h3>
                    <p>Sách có sẵn</p>
                </div>
                </a>
            </div>
            
            <!-- Đơn hàng -->
            <div class="col-md-6">
            <a href="donhangServlet">
                <div class="stats-card text-center card-green">
                    <i class="fas fa-shopping-bag icon"></i>
                    <h3>567</h3>
                    <p>Đơn hàng</p>
                </div>
            </a>
            </div>
            
        </div>
    </div>

    <!-- Actions Section -->
    <div class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="stats-card">
                    <h3 class="mb-4">
                        <i class="fas fa-rocket me-2"></i>
                        Bạn muốn làm gì hôm nay?
                    </h3>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <a href="menusachServlet">
                                <button class="action-btn w-100">
                                    <i class="fas fa-book me-2"></i>
                                    Mua sách
                                </button>
                            </a>
                        </div>
                        <div class="col-md-6 mb-3">
                        <a href="giohangServlet">
                            <button class="action-btn w-100">
                                <i class="fas fa-shopping-cart me-2"></i>
                                Xem giỏ hàng
                            </button>
                        </a>
                        </div>
                        <div class="col-md-6 mb-3">
                            <a href="donhangServlet">
                                <button class="action-btn w-100">
                                    <i class="fas fa-history me-2"></i>
                                    Lịch sử đơn hàng
                                </button>
                            </a>
                        </div>
                        <div class="col-md-6 mb-3">
                            <%
                            if (isLoggedIn) {
                            %>
                            <button class="action-btn btn-logout w-100" onclick="logout()">
                                <i class="fas fa-sign-out-alt me-2"></i> Đăng xuất
                            </button>
                            <%
                            } else {
                            %>
                            <a href="dangnhapServlet" style="text-decoration: none;">
                                <button class="action-btn action-btn-login w-100">
                                    <i class="fas fa-sign-in-alt me-2"></i> Đăng nhập
                                </button>
                            </a>
                            <%
                            }
                            %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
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

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
    function logout() {
        if (confirm('Bạn có chắc muốn đăng xuất?')) {
            window.location.href = 'dangnhapServlet?action=logout';
        }
    }
    </script>
    
</body>
</html>