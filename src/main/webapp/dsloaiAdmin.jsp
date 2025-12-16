<%@page import="Model.loai"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Loại Sách - Admin</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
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
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 30px;
        }
        
        .page-header h2 {
            color: #1e3c72;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .btn-add-new {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-add-new:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
            color: white;
        }
        
        .table-wrapper {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
        }
        
        .table {
            margin-bottom: 0;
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
            border: none;
            font-weight: 500;
            transition: all 0.3s;
            margin: 0 3px;
        }
        
        .btn-edit {
            background: #3498db;
            color: white;
        }
        
        .btn-edit:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }
        
        .btn-delete {
            background: #e74c3c;
            color: white;
        }
        
        .btn-delete:hover {
            background: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.3);
        }
        
        .badge-maloai {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 8px 15px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #6c757d;
        }
        
        .empty-state i {
            font-size: 80px;
            color: #dee2e6;
            margin-bottom: 20px;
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
                        <a class="nav-link active" href="adminLoaiServlet">
                            <i class="fas fa-list me-1"></i> Quản Lý Loại
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="adminSachServlet">
                            <i class="fas fa-book me-1"></i> Quản Lý Sách
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="adminXacNhanDonServlet">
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
        <!-- Page Header -->
        <div class="page-header">
            <div class="d-flex justify-content-between align-items-center">
                <h2>
                    <i class="fas fa-list-alt"></i>
                    Quản Lý Loại Sách
                </h2>
                <a href="loaiAdminServlet?action=showAdd" class="btn btn-add-new">
                    <i class="fas fa-plus-circle me-2"></i>
                    Thêm Loại Mới
                </a>
            </div>
        </div>
        
        <%
        ArrayList<loai> dsLoai = (ArrayList<loai>) request.getAttribute("dsLoai");
        if (dsLoai == null) dsLoai = new ArrayList<>();
        %>
        
        <!-- Table -->
        <div class="table-wrapper">
            <% if (!dsLoai.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th style="width: 10%;">STT</th>
                            <th style="width: 25%;">Mã Loại</th>
                            <th style="width: 45%;">Tên Loại</th>
                            <th style="width: 20%;" class="text-center">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        int stt = 1;
                        for (loai l : dsLoai) {
                        %>
                        <tr>
                            <td><strong>#<%= stt++ %></strong></td>
                            <td>
                                <span class="badge-maloai">
                                    <%= l.getMaLoai() %>
                                </span>
                            </td>
                            <td>
                                <i class="fas fa-tag me-2 text-primary"></i>
                                <strong><%= l.getTenLoai() %></strong>
                            </td>
                            <td class="text-center">
                                <a href="loaiAdminServlet?action=showEdit&maloai=<%= l.getMaLoai() %>" 
                                   class="btn btn-action btn-edit">
                                    <i class="fas fa-edit me-1"></i> Sửa
                                </a>
                                <a href="loaiAdminServlet?action=delete&maloai=<%= java.net.URLEncoder.encode(l.getMaLoai(), "UTF-8") %>" 
								   class="btn btn-action btn-delete" 
								   onclick="return confirm('Bạn có chắc chắn muốn xóa loại <%= l.getTenLoai() %>? Tất cả sách thuộc loại này sẽ bị xóa vĩnh viễn!')">
								    <i class="fas fa-trash-alt me-1"></i> Xóa
								</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-folder-open"></i>
                <h5>Chưa có loại sách nào</h5>
                <p class="text-muted">Nhấn nút "Thêm Loại Mới" để bắt đầu</p>
            </div>
            <% } %>
        </div>
    </div>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Hiển thị thông báo thành công/lỗi (nếu có)
        <%
        String successMsg = (String) session.getAttribute("success_message");
        String errorMsg = (String) session.getAttribute("error_message");
        String warningMsg = (String) session.getAttribute("warning_message");
        
        if (successMsg != null) {
            session.removeAttribute("success_message");
        %>
            Swal.fire({
                icon: 'success',
                title: 'Thành Công!',
                text: '<%= successMsg %>',
                confirmButtonColor: '#667eea'
            });
        <% } %>
        
        <% if (errorMsg != null) {
            session.removeAttribute("error_message");
        %>
            Swal.fire({
                icon: 'error',
                title: 'Lỗi!',
                text: '<%= errorMsg %>',
                confirmButtonColor: '#e74c3c'
            });
        <% } %>
        
        <% if (warningMsg != null) {
            session.removeAttribute("warning_message");
        %>
            Swal.fire({
                icon: 'warning',
                title: 'Cảnh Báo!',
                text: '<%= warningMsg %>',
                confirmButtonColor: '#f39c12'
            });
        <% } %>
        
        // Xác nhận xóa
        function confirmDelete(maloai, tenloai) {
            Swal.fire({
                title: 'Bạn có chắc chắn?',
                html: `<strong>Muốn xóa loại này?</strong><br><span style="color: red;">Tất cả sách thuộc loại này sẽ bị xóa!</span>`,
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#e74c3c',
                cancelButtonColor: '#95a5a6',
                confirmButtonText: 'Xóa',
                cancelButtonText: 'Hủy'
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = 'loaiAdminServlet?action=delete&maloai=' + maloai;
                }
            });
        }
    </script>
</body>
</html>