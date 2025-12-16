<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Lỗi Hệ Thống</title>
</head>
<body>
    <h1>Lỗi Hệ Thống</h1>
    <p>Đã xảy ra sự cố trong quá trình tải dữ liệu.</p>
    <% String errorMessage = (String) request.getAttribute("error_message"); %>
    <% if (errorMessage != null) { %>
        <div style="border: 1px solid red; padding: 10px;">
            <strong>Chi tiết lỗi:</strong> <%= errorMessage %>
        </div>
    <% } %>
    <p><a href="menusachServlet">Quay lại trang Sách</a></p>
</body>
</html>