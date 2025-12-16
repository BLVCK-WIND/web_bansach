<%@page import="Model.sach"%>
<%@page import="Model.loai"%>
<%@page import="java.util.ArrayList"%>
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
        
        /* Phân trang styles */
        .pagination-wrapper {
            margin-top: 30px;
            margin-bottom: 20px;
        }
        
        .pagination .page-link {
            color: #667eea;
            border: 1px solid #dee2e6;
            padding: 10px 15px;
            margin: 0 3px;
            border-radius: 8px;
            transition: all 0.3s;
        }
        
        .pagination .page-link:hover {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: #667eea;
            transform: translateY(-2px);
        }
        
        .pagination .page-item.active .page-link {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-color: #667eea;
            color: white;
            font-weight: 600;
        }
        
        .pagination .page-item.disabled .page-link {
            color: #6c757d;
            pointer-events: none;
            background-color: #f8f9fa;
        }
        
        .page-info {
            text-align: center;
            margin-bottom: 15px;
            color: #6c757d;
            font-size: 14px;
        }
        /* Style cho danh mục Sách Mới */
.category-special {
    background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%) !important;
    color: white !important;
    box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
    border: none !important;
    position: relative;
    overflow: hidden;
}

.category-special::before {
    content: '✨';
    position: absolute;
    right: 10px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 1.5rem;
    animation: sparkle 2s infinite;
}

@keyframes sparkle {
    0%, 100% {
        opacity: 0.5;
        transform: translateY(-50%) scale(1);
    }
    50% {
        opacity: 1;
        transform: translateY(-50%) scale(1.2);
    }
}

.category-special:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(255, 107, 107, 0.6);
}

.category-special .category-icon {
    color: white !important;
}

.new-badge {
    background: rgba(255, 255, 255, 0.3);
    padding: 2px 8px;
    border-radius: 10px;
    font-size: 0.7rem;
    font-weight: bold;
    margin-left: 8px;
    animation: pulse 2s infinite;
}

@keyframes pulse {
    0%, 100% {
        transform: scale(1);
    }
    50% {
        transform: scale(1.05);
    }
}

	/* Style cho danh mục thường */
	.category-normal {
	    background: white;
	    border: 2px solid #e0e0e0;
	    color: #333;
	    transition: all 0.3s;
	}
	
	.category-normal:hover {
	    border-color: #667eea;
	    transform: translateX(5px);
	}
	
	.category-normal.active {
	    background: #667eea;
	    color: white;
	    border-color: #667eea;
	}
	
	/* Container chung */
	.category-item {
	    display: block;
	    padding: 15px 20px;
	    margin: 10px 0;
	    border-radius: 10px;
	    text-decoration: none;
	    transition: all 0.3s;
	    font-weight: 500;
	}
	
	.category-divider {
	    border-top: 2px dashed #e0e0e0;
	    margin: 20px 0;
	    position: relative;
	}
	
	.category-divider::after {
	    content: 'Danh mục khác';
	    position: absolute;
	    top: -10px;
	    left: 50%;
	    transform: translateX(-50%);
	    background: white;
	    padding: 0 10px;
	    color: #999;
	    font-size: 0.8rem;
	}
	
	.category-section-title {
	    color: #999;
	    font-size: 0.85rem;
	    font-weight: 600;
	    text-transform: uppercase;
	    margin-top: 20px;
	    margin-bottom: 10px;
	    padding-left: 5px;
	}
	
	.category-item {
    display: block;
    padding: 12px 20px;
    margin: 8px 0;
    border-radius: 8px;
    text-decoration: none;
    color: #333;
    transition: all 0.3s;
    border: 2px solid transparent;
}

.category-item:hover {
    background: #f8f9fc;
    transform: translateX(5px);
}

.category-item.active {
    background: #667eea;
    color: white;
    border-color: #667eea;
}

	/* Style đặc biệt cho Sách Mới */
	.category-new {
	    background: linear-gradient(135deg, rgba(255, 107, 107, 0.1) 0%, rgba(238, 90, 111, 0.1) 100%);
	    border-color: #ff6b6b;
	    font-weight: 600;
	}
	
	.category-new:hover {
	    background: linear-gradient(135deg, rgba(255, 107, 107, 0.15) 0%, rgba(238, 90, 111, 0.15) 100%);
	    border-color: #ff6b6b;
	}
	
	.category-new.active {
	    background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%);
	    color: white;
	    border-color: #ff6b6b;
	}
	
	.new-badge {
	    background: #ff6b6b;
	    color: white;
	    padding: 2px 8px;
	    border-radius: 10px;
	    font-size: 0.7rem;
	    font-weight: 700;
	    margin-left: 8px;
	}
	
	.category-new.active .new-badge {
	    background: rgba(255, 255, 255, 0.3);
	}
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
<main class="flex-grow-1">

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
                        <a class="nav-link active" href="menusachServlet">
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
 							<i class="fas fa-sign-in-alt me-1"></i> Đăng nhập
						</a> 
						<%
 						}
 						%>
					</li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container-fluid mt-3">
    <%
    ArrayList<loai> dsloai = (ArrayList<loai>) request.getAttribute("dsloai");
    ArrayList<sach> dssach = (ArrayList<sach>) request.getAttribute("dssach");
    Integer currentPage = (Integer) request.getAttribute("currentPage");
    Integer totalPages = (Integer) request.getAttribute("totalPages");
    Integer totalItems = (Integer) request.getAttribute("totalItems");
    String maloai = (String) request.getAttribute("maloai");
    String key = (String) request.getAttribute("key");
    
    if (dsloai == null || dssach == null) {
    	response.sendRedirect("menusachServlet");
    	return;
    }
    
    // Tạo base URL cho phân trang
    String baseUrl = "menusachServlet?";
    if (maloai != null && !maloai.trim().isEmpty()) {
        baseUrl += "ml=" + maloai + "&";
    } else if (key != null && !key.trim().isEmpty()) {
        baseUrl += "txttk=" + key + "&";
    }
    %>
        <div class="row">
        
            <!-- Danh mục bên trái -->
            <div class="col-sm-3">
                <h4>Danh mục</h4>
                <ul class="list-group">
				<%
				loai sachMoi = null;
				ArrayList<loai> dsLoaiKhac = new ArrayList<>();
				
				if (dsloai != null) {
				    for (loai l : dsloai) {
				        if ("MOI".equalsIgnoreCase(l.getMaLoai())) {
				            sachMoi = l;
				        } else {
				            dsLoaiKhac.add(l);
				        }
				    }
				}
				%>
				
				<div class="category-list">
				    <!-- 1. SÁCH MỚI - Đứng đầu, nổi bật -->
				    <% if (sachMoi != null) { 
				        boolean isActive = "MOI".equalsIgnoreCase(maloai);
				    %>
				    <a href="menusachServlet?ml=<%= sachMoi.getMaLoai() %>" 
				       class="category-item category-new <%= isActive ? "active" : "" %>">
				        <i class="fas fa-star me-2"></i>
				        <%= sachMoi.getTenLoai() %>
				        <span class="new-badge">NEW</span>
				    </a>
				    <% } %>
                    <li class="list-group-item">
                        <a href="menusachServlet" class="text-decoration-none">
                            <strong>Tất cả sách</strong>
                        </a>
                    </li>
                    <%
                        for (loai L : dsloai) {
                    %>
                        <li class="list-group-item">
                            <a href="menusachServlet?ml=<%=L.getMaLoai()%>" class="text-decoration-none">
                                <%=L.getTenLoai()%>
                            </a>
                        </li>
                    <% 
                        }
                    %>
                </ul>
            </div>
            
            <!-- Danh sách sách ở giữa -->
            <div class="col-sm-6">
                <div class="row">
                    <%
                        if(!dssach.isEmpty()) {
                            for (sach s : dssach) {
                    %>
                        <div class="col-sm-4 text-center mb-4">
                            <img src="<%=s.getAnh()%>" class="img-fluid p-1 border border-black" alt="<%=s.getTenSach()%>" 
                                 style="width:200px; height:250px; object-fit: cover;"> <br>
                            <strong><%=s.getTenSach()%></strong> <br>
                            Tác giả: <%=s.getTacGia()%> <br>
                            Giá: <%=String.format("%,d", s.getGia())%> VNĐ <br>
                            <a href="giohangServlet?action=add&ms=<%=s.getMaSach()%>&ts=<%=s.getTenSach()%>&gia=<%=s.getGia()%>&anh=<%=s.getAnh()%>" 
                               onclick="return KiemTraDangNhap(<%= isLoggedIn %>);">
                                <img src="buynow.jpg" alt="Buy Now">
                            </a>
                        </div>
                    <% 
                            }
                        } else {
                    %>
                        <div class="col-12">
                            <div class="alert alert-warning">
                                Không tìm thấy sách nào!
                            </div>
                        </div>
                    <%
                        }
                    %>
                </div>
                
                <!-- PHÂN TRANG -->
                <% if (totalPages != null && totalPages > 1) { %>
                <div class="pagination-wrapper">
                    <div class="page-info">
                        Hiển thị trang <%= currentPage %> / <%= totalPages %> 
                        (Tổng <%= totalItems %> sách)
                    </div>
                    
                    <nav aria-label="Page navigation">
                        <ul class="pagination justify-content-center">
                            <!-- Nút Previous -->
                            <li class="page-item <%= (currentPage == 1) ? "disabled" : "" %>">
                                <a class="page-link" href="<%= baseUrl %>page=<%= currentPage - 1 %>" 
                                   aria-label="Previous">
                                    <i class="fas fa-chevron-left"></i>
                                </a>
                            </li>
                            
                            <%
                            // Logic hiển thị số trang
                            int startPage = Math.max(1, currentPage - 2);
                            int endPage = Math.min(totalPages, currentPage + 2);
                            
                            // Nút trang đầu
                            if (startPage > 1) {
                            %>
                                <li class="page-item">
                                    <a class="page-link" href="<%= baseUrl %>page=1">1</a>
                                </li>
                                <% if (startPage > 2) { %>
                                    <li class="page-item disabled">
                                        <span class="page-link">...</span>
                                    </li>
                                <% } %>
                            <% } %>
                            
                            <!-- Các trang ở giữa -->
                            <% for (int i = startPage; i <= endPage; i++) { %>
                                <li class="page-item <%= (i == currentPage) ? "active" : "" %>">
                                    <a class="page-link" href="<%= baseUrl %>page=<%= i %>">
                                        <%= i %>
                                    </a>
                                </li>
                            <% } %>
                            
                            <!-- Nút trang cuối -->
                            <% if (endPage < totalPages) { %>
                                <% if (endPage < totalPages - 1) { %>
                                    <li class="page-item disabled">
                                        <span class="page-link">...</span>
                                    </li>
                                <% } %>
                                <li class="page-item">
                                    <a class="page-link" href="<%= baseUrl %>page=<%= totalPages %>">
                                        <%= totalPages %>
                                    </a>
                                </li>
                            <% } %>
                            
                            <!-- Nút Next -->
                            <li class="page-item <%= (currentPage == totalPages) ? "disabled" : "" %>">
                                <a class="page-link" href="<%= baseUrl %>page=<%= currentPage + 1 %>" 
                                   aria-label="Next">
                                    <i class="fas fa-chevron-right"></i>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </div>
                <% } %>
            </div>
            
            <!-- Tìm kiếm bên phải -->
            <div class="col-sm-3">
                <h4>Tìm Kiếm</h4>
                <form action="menusachServlet" method="post">
                    <input type="text" name="txttk" class="form-control" 
                           placeholder="Nhập tên sách hoặc tác giả..." 
                           value="<%= (key != null) ? key : "" %>"> <br>
                    <input type="submit" name="buttk" class="btn btn-primary" value="Search">
                </form>
            </div>
        </div>
    </div>
</main>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-4 bg-dark text-white p-4">
    <div class="container">
        <p class="mb-0">
            <i class="fas fa-copyright me-1"></i> 2024 BookStore Online. All rights reserved.
        </p>
    </div>
</footer>

<script>
    function KiemTraDangNhap(isLoggedIn) {
        if (isLoggedIn) {
            return true;
        } else {
            if (confirm("Vui lòng đăng nhập để thực hiện chức năng này.")) {
                window.location.href = 'dangnhapServlet';
            } else {
                window.location.href = 'trangchuServlet';
            }
            return false;
        }
    }
    function logout() {
        if (confirm('Bạn có chắc muốn đăng xuất?')) {
            window.location.href = 'dangnhapServlet?action=logout';
        }
    }
</script>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>