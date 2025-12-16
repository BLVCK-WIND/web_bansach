package Controller;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Model.ketnoi;
import Model.mahoaMD5;

/**
 * Servlet implementation class dangkyServlet
 */
@WebServlet("/dangkyServlet")
public class dangkyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public dangkyServlet() {
        super();
        // TODO Auto-generated constructor stub
    }
 // Kiểm tra username đã tồn tại chưa
    private boolean isUsernameExists(String username) {
        ketnoi kn = new ketnoi();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            kn.ketnoi();
            conn = kn.cn;
            String sql = "SELECT COUNT(*) FROM KhachHang WHERE tendn = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return false;
    }
    
    // Kiểm tra email đã tồn tại chưa
    private boolean isEmailExists(String email) {
        ketnoi kn = new ketnoi();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            kn.ketnoi();
            conn = kn.cn;
            String sql = "SELECT COUNT(*) FROM KhachHang WHERE email = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, email);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return false;
    }
    private boolean insertKhachHang(String hoten, String diachi, String sodt, String email, String tendn, String pass) {
        ketnoi kn = new ketnoi();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            System.out.println("=== BẮT ĐẦU INSERT ===");
            kn.ketnoi();
            conn = kn.cn;
            
            // Lấy makh lớn nhất hiện tại
            String sqlGetMax = "SELECT ISNULL(MAX(makh), 0) + 1 AS nextId FROM KhachHang";
            pstmt = conn.prepareStatement(sqlGetMax);
            rs = pstmt.executeQuery();
            
            int nextMakh = 1;
            if (rs.next()) {
                nextMakh = rs.getInt("nextId");
            }
            rs.close();
            pstmt.close();
            
            System.out.println("Makh tiếp theo: " + nextMakh);
            
            // Insert với makh
            String sql = "INSERT INTO KhachHang (makh, hoten, diachi, sodt, email, tendn, pass) VALUES (?, ?, ?, ?, ?, ?, ?)";
            System.out.println("SQL: " + sql);
            System.out.println("Data: " + nextMakh + ", " + hoten + ", " + diachi + ", " + sodt + ", " + email + ", " + tendn);
            
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, nextMakh);
            pstmt.setString(2, hoten);
            pstmt.setString(3, diachi);
            pstmt.setString(4, sodt);
            pstmt.setString(5, email);
            pstmt.setString(6, tendn);
            pstmt.setString(7, pass);
            
            int result = pstmt.executeUpdate();
            System.out.println("Kết quả INSERT: " + result + " dòng");
            System.out.println("=== KẾT THÚC INSERT THÀNH CÔNG ===");
            return result > 0;
            
        } catch (Exception e) {
            System.err.println("❌ LỖI INSERT: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.getRequestDispatcher("dangky.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Set encoding UTF-8
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // Lấy dữ liệu từ form
        String fullname = request.getParameter("txtFullname");
        String address = request.getParameter("txtAddress");
        String phone = request.getParameter("txtPhone");
        String email = request.getParameter("txtEmail");
        String username = request.getParameter("txtUsername");
        String password = request.getParameter("txtPassword");
        String confirmPassword = request.getParameter("txtConfirmPassword");
        
        // Validation cơ bản
        if (fullname == null || fullname.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập họ và tên!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        if (address == null || address.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập địa chỉ!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        if (phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập số điện thoại!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra định dạng số điện thoại
        if (!phone.matches("[0-9]{10,11}")) {
            request.setAttribute("error", "Số điện thoại không hợp lệ! (10-11 chữ số)");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập email!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra định dạng email
        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            request.setAttribute("error", "Email không hợp lệ!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        if (username == null || username.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập tên đăng nhập!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra định dạng username
        if (!username.matches("[a-zA-Z0-9_]{4,20}")) {
            request.setAttribute("error", "Tên đăng nhập không hợp lệ! (4-20 ký tự, chỉ chữ cái, số và dấu gạch dưới)");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        if (password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập mật khẩu!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        if (password.length() < 1) {
            request.setAttribute("error", "Mật khẩu phải có ít nhất 1 ký tự!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra mật khẩu khớp
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu và xác nhận mật khẩu không khớp!");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra username đã tồn tại
        if (isUsernameExists(username)) {
            request.setAttribute("error", "Tên đăng nhập đã tồn tại! Vui lòng chọn tên khác.");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        // Kiểm tra email đã tồn tại
        if (isEmailExists(email)) {
            request.setAttribute("error", "Email đã được sử dụng! Vui lòng dùng email khác.");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
            return;
        }
        
        // Thêm khách hàng vào database
        String hashedPassword = null;
		try {
			hashedPassword = mahoaMD5.encrypt(password);
		} catch (NoSuchAlgorithmException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (UnsupportedEncodingException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} // ⭐ MÃ HÓA
        boolean success = insertKhachHang(fullname, address, phone, email, username, hashedPassword); // ⭐ LƯU MẬT KHẨU ĐÃ MÃ HÓA
        
        if (success) {
            // Đăng ký thành công
            request.setAttribute("success", "Đăng ký thành công! Bạn có thể đăng nhập ngay.");
            request.setAttribute("showLoginButton", true);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
        } else {
            // Đăng ký thất bại
            request.setAttribute("error", "Đăng ký thất bại! Vui lòng thử lại sau.");
            request.setAttribute("fullname", fullname);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.setAttribute("username", username);
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
        }
	}

}
