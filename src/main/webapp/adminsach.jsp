<%@page import="Model.sach"%>
<%@page import="Model.loai"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản Lý Sách - Admin</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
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
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }
        
        .page-header h2 {
            color: #1e3c72;
            font-weight: 700;
            margin: 0;
        }
        
        .filter-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 30px;
        }
        
        .filter-card h5 {
            color: #1e3c72;
            font-weight: 700;
            margin-bottom: 20px;
        }
        
        .form-control, .form-select {
            border-radius: 10px;
            border: 1px solid #ddd;
            padding: 12px 15px;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        
        .btn-primary-custom {
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            transition: all 0.3s;
        }
        
        .btn-primary-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
            color: white;
        }
        
        .btn-success-custom {
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
            color: white;
            border: none;
            transition: all 0.3s;
        }
        
        .btn-success-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(46, 204, 113, 0.4);
            color: white;
        }
        
        .btn-reset {
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            background: #6c757d;
            color: white;
            border: none;
            transition: all 0.3s;
        }
        
        .btn-reset:hover {
            background: #5a6268;
            transform: translateY(-2px);
        }
        
        .books-table-wrapper {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
        }
        
        .books-table-wrapper h4 {
            color: #1e3c72;
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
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
            font-size: 0.9rem;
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
        
        .book-img {
            width: 50px;
            height: 65px;
            object-fit: cover;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        
        .btn-action {
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            color: white;
            text-decoration: none;
            display: inline-block;
            font-size: 0.85rem;
            margin: 2px;
        }
        
        .btn-edit {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
        }
        
        .btn-edit:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(52, 152, 219, 0.3);
        }
        
        .btn-delete {
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
        }
        
        .btn-delete:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(231, 76, 60, 0.3);
        }
        
        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: #6c757d;
        }
        
        .empty-state i {
            font-size: 64px;
            color: #dee2e6;
            margin-bottom: 20px;
        }
        
        .stats-badge {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            color: #667eea;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
        }
        
        .modal-content {
            border-radius: 15px;
        }
        
        .modal-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0;
        }
        
        .modal-body {
            padding: 30px;
        }
        
        .form-label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 8px;
        }
        
        .image-preview {
            max-width: 200px;
            max-height: 250px;
            margin-top: 10px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .alert {
            border-radius: 10px;
            border: none;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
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
                        <a class="nav-link" href="loaiAdminServlet">
                            <i class="fas fa-list me-1"></i> Quản Lý Loại
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="adminSachServlet">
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
        <%
        String message = (String) session.getAttribute("message");
        if (message != null) {
            session.removeAttribute("message");
        %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>
            <%= message %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <% } %>
        
        <%
        ArrayList<sach> dsSach = (ArrayList<sach>) request.getAttribute("dsSach");
        ArrayList<loai> dsLoai = (ArrayList<loai>) request.getAttribute("dsLoai");
        String selectedLoai = (String) request.getAttribute("selectedLoai");
        String searchKeyword = (String) request.getAttribute("searchKeyword");
        sach sachEdit = (sach) request.getAttribute("sachEdit");
        
        if (dsSach == null) dsSach = new ArrayList<>();
        if (dsLoai == null) dsLoai = new ArrayList<>();
        %>
        
        <div class="page-header">
            <div class="d-flex justify-content-between align-items-center">
                <h2><i class="fas fa-book me-2"></i>Quản Lý Sách</h2>
                <button class="btn-success-custom" data-bs-toggle="modal" data-bs-target="#modalThemSach">
                    <i class="fas fa-plus me-2"></i>Thêm Sách Mới
                </button>
            </div>
        </div>
        
        <!-- Filter Card -->
        <div class="filter-card">
            <h5><i class="fas fa-filter me-2"></i>Tìm Kiếm & Lọc</h5>
            <form method="get" action="adminSachServlet">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label">
                            <i class="fas fa-list-ul me-1"></i>
                            Loại Sách
                        </label>
                        <select name="maloai" class="form-select">
                            <option value="">Tất cả loại</option>
                            <% for (loai l : dsLoai) { %>
                            <option value="<%= l.getMaLoai() %>" 
                                <%= (selectedLoai != null && selectedLoai.equals(l.getMaLoai())) ? "selected" : "" %>>
                                <%= l.getTenLoai() %>
                            </option>
                            <% } %>
                        </select>
                    </div>
                    <div class="col-md-5">
                        <label class="form-label">
                            <i class="fas fa-search me-1"></i>
                            Tìm Kiếm
                        </label>
                        <input type="text" name="keyword" class="form-control" 
                               placeholder="Tìm theo mã, tên sách hoặc tác giả..."
                               value="<%= searchKeyword != null ? searchKeyword : "" %>">
                    </div>
                    <div class="col-md-3 d-flex align-items-end gap-2">
                        <button type="submit" class="btn-primary-custom flex-fill">
                            <i class="fas fa-search me-2"></i>Tìm Kiếm
                        </button>
                        <a href="adminSachServlet" class="btn-reset">
                            <i class="fas fa-redo me-2"></i>Reset
                        </a>
                    </div>
                </div>
            </form>
        </div>
        
        <!-- Books Table -->
        <div class="books-table-wrapper">
            <h4>
                <span>
                    <i class="fas fa-book-open me-2"></i>
                    Danh Sách Sách
                </span>
                <span class="stats-badge">
                    Tổng: <%= dsSach.size() %> sách
                </span>
            </h4>
            
            <% if (!dsSach.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Ảnh</th>
                            <th>Mã Sách</th>
                            <th>Tên Sách</th>
                            <th>Tác Giả</th>
                            <th>Loại</th>
                            <th class="text-center">SL</th>
                            <th class="text-end">Giá</th>
                            <th class="text-center">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (sach s : dsSach) { %>
                        <tr>
                            <td>
                                <% if (s.getAnh() != null && !s.getAnh().isEmpty()) { %>
                                <img src="<%= s.getAnh() %>" class="book-img" alt="<%= s.getTenSach() %>">
                                <% } else { %>
                                <div class="book-img d-flex align-items-center justify-content-center bg-light">
                                    <i class="fas fa-book text-muted"></i>
                                </div>
                                <% } %>
                            </td>
                            <td><strong><%= s.getMaSach() %></strong></td>
                            <td><%= s.getTenSach() %></td>
                            <td><%= s.getTacGia() %></td>
                            <td>
                                <% 
                                String tenLoai = "";
                                for (loai l : dsLoai) {
                                    if (l.getMaLoai().equals(s.getMaLoai())) {
                                        tenLoai = l.getTenLoai();
                                        break;
                                    }
                                }
                                %>
                                <%= tenLoai %>
                            </td>
                            <td class="text-center"><%= s.getSoLuong() %></td>
                            <td class="text-end">
                                <strong class="text-danger">
                                    <%= String.format("%,d", s.getGia()) %> ₫
                                </strong>
                            </td>
                            <td class="text-center">
                                <a href="adminSachServlet?action=sua&masach=<%= s.getMaSach() %>" 
                                   class="btn-action btn-edit">
                                    <i class="fas fa-edit me-1"></i> Sửa
                                </a>
                                <a href="adminSachServlet?action=xoa&masach=<%= s.getMaSach() %>" 
                                   class="btn-action btn-delete"
                                   onclick="return confirm('Bạn có chắc muốn xóa sách <%= s.getTenSach() %>?')">
                                    <i class="fas fa-trash me-1"></i> Xóa
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <h5>Không tìm thấy sách nào</h5>
                <p class="text-muted">Thử thay đổi bộ lọc hoặc thêm sách mới</p>
            </div>
            <% } %>
        </div>
    </div>

    <!-- Modal Thêm Sách -->
    <div class="modal fade" id="modalThemSach" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="fas fa-plus-circle me-2"></i>
                        Thêm Sách Mới
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form method="post" action="adminSachServlet" enctype="multipart/form-data">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="them">
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Mã Sách <span class="text-danger">*</span></label>
                                <input type="text" name="masach" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Tên Sách <span class="text-danger">*</span></label>
                                <input type="text" name="tensach" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Tác Giả <span class="text-danger">*</span></label>
                                <input type="text" name="tacgia" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Loại Sách <span class="text-danger">*</span></label>
                                <select name="maloai" class="form-select" required>
                                    <option value="">-- Chọn loại --</option>
                                    <% for (loai l : dsLoai) { %>
                                    <option value="<%= l.getMaLoai() %>"><%= l.getTenLoai() %></option>
                                    <% } %>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Số Lượng <span class="text-danger">*</span></label>
                                <input type="number" name="soluong" class="form-control" min="0" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Giá <span class="text-danger">*</span></label>
                                <input type="number" name="gia" class="form-control" min="0" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Ảnh Sách</label>
                                <input type="file" name="anh" class="form-control" accept="image/*" 
                                       onchange="previewImage(this, 'previewThem')">
                                <img id="previewThem" class="image-preview" style="display: none;">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn-success-custom">
                            <i class="fas fa-save me-2"></i>Lưu Sách
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Sửa Sách -->
    <% if (sachEdit != null) { %>
    <div class="modal fade show" id="modalSuaSach" tabindex="-1" style="display: block;">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="fas fa-edit me-2"></i>
                        Chỉnh Sửa Sách
                    </h5>
                    <button type="button" class="btn-close btn-close-white" onclick="window.location='adminSachServlet'"></button>
                </div>
                <form method="post" action="adminSachServlet" enctype="multipart/form-data">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="sua">
                        <input type="hidden" name="oldImage" value="<%= sachEdit.getAnh() %>">
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Mã Sách</label>
                                <input type="text" name="masach" class="form-control" 
                                       value="<%= sachEdit.getMaSach() %>" readonly>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Tên Sách <span class="text-danger">*</span></label>
                                <input type="text" name="tensach" class="form-control" 
                                       value="<%= sachEdit.getTenSach() %>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Tác Giả <span class="text-danger">*</span></label>
                                <input type="text" name="tacgia" class="form-control" 
                                       value="<%= sachEdit.getTacGia() %>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Loại Sách <span class="text-danger">*</span></label>
                                <select name="maloai" class="form-select" required>
                                    <% for (loai l : dsLoai) { %>
                                    <option value="<%= l.getMaLoai() %>" 
                                        <%= sachEdit.getMaLoai().equals(l.getMaLoai()) ? "selected" : "" %>>
                                        <%= l.getTenLoai() %>
                                    </option>
                                    <% } %>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Số Lượng <span class="text-danger">*</span></label>
                                <input type="number" name="soluong" class="form-control" 
                                       value="<%= sachEdit.getSoLuong() %>" min="0" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Giá <span class="text-danger">*</span></label>
                                <input type="number" name="gia" class="form-control" 
                                       value="<%= sachEdit.getGia() %>" min="0" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Ảnh Sách</label>
                                <input type="file" name="anh" class="form-control" accept="image/*" 
                                       onchange="previewImage(this, 'previewSua')">
                                <small class="text-muted">Để trống nếu không thay đổi ảnh</small>
                                <% if (sachEdit.getAnh() != null && !sachEdit.getAnh().isEmpty()) { %>
                                <div class="mt-2">
                                    <p class="mb-1"><strong>Ảnh hiện tại:</strong></p>
                                    <img src="<%= sachEdit.getAnh() %>" class="image-preview">
                                </div>
                                <% } %>
                                <img id="previewSua" class="image-preview" style="display: none;">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" onclick="window.location='adminSachServlet'">Hủy</button>
                        <button type="submit" class="btn-primary-custom">
                            <i class="fas fa-save me-2"></i>Cập Nhật
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="modal-backdrop fade show"></div>
    <% } %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    function previewImage(input, previewId) {
        const preview = document.getElementById(previewId);
        if (input.files && input.files[0]) {
            const reader = new FileReader();
            reader.onload = function(e) {
                preview.src = e.target.result;
                preview.style.display = 'block';
            };
            reader.readAsDataURL(input.files[0]);
        }
    }
    </script>
</body>
</html>