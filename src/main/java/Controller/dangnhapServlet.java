package Controller;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.security.NoSuchAlgorithmException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.khachhang;
import Model.khachhangdao;
import Model.mahoaMD5;

/**
 * Servlet implementation class dangnhapServlet
 */
@WebServlet("/dangnhapServlet")
public class dangnhapServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public dangnhapServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
 // Controller/dangnhapServlet.java

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	// 1. Cài đặt encoding và RequestDispatcher (Giữ nguyên)
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        RequestDispatcher rds = request.getRequestDispatcher("dangnhap.jsp");
        
        // Lấy Session, tạo mới nếu chưa có.
        HttpSession session = request.getSession(true);
        
        // Khởi tạo/Lấy biến đếm số lần đăng nhập sai
        // Nếu chưa có, mặc định là 0.
        Integer loginAttempts = (Integer) session.getAttribute("loginAttempts");
        if (loginAttempts == null) {
            loginAttempts = 0;
            session.setAttribute("loginAttempts", loginAttempts);
        }

        // ... (Phần xử lý ĐĂNG XUẤT giữ nguyên) ...

        // --- 3. Xử lý ĐĂNG NHẬP ---
        String username = request.getParameter("txtun");
        String password = request.getParameter("txtpass");

        if (username != null && password != null) {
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

            // Kiểm tra điều kiện trống (Giữ nguyên)
            if (username.trim().isEmpty() || password.trim().isEmpty()) {
                request.setAttribute("error", "Vui lòng điền đầy đủ thông tin");
                rds.forward(request, response);
                return;
            }

            // --- Bổ sung 1: Xử lý CAPTCHA nếu đạt ngưỡng 3 lần sai ---
            if (loginAttempts >= 3) {
                
                // B1: Lấy thông tin CAPTCHA do SimpleCaptchaServlet đã lưu vào Session
                nl.captcha.Captcha captcha = (nl.captcha.Captcha) session.getAttribute(nl.captcha.Captcha.NAME);
                String captchaAnswer = request.getParameter("txtCaptcha"); // Tên input field mới
                
                // B2: Kiểm tra CAPTCHA
                if (captcha == null || captchaAnswer == null || !captcha.isCorrect(captchaAnswer)) {
                    // CAPTCHA sai
                    loginAttempts++; // Tăng số lần thử sai
                    session.setAttribute("loginAttempts", loginAttempts);
                    request.setAttribute("error", "Sai mã CAPTCHA hoặc tên đăng nhập/mật khẩu.");
                    request.setAttribute("username", username);
                    rds.forward(request, response);
                    return;
                }
                // Nếu CAPTCHA đúng, code chạy tiếp xuống phần kiểm tra DB
            }
            
            // --- Kiểm tra đăng nhập từ CSDL (Giữ nguyên) ---
            try {
                khachhangdao khdao = new khachhangdao();
                khachhang kh = khdao.ktdangnhap(username, hashedPassword);

                if (kh != null) { // Đăng nhập thành công
                    // Đăng nhập thành công, RESET số lần thử
                    session.setAttribute("loginAttempts", 0); 
                    
                    // Lưu thông tin người dùng vào Session (Giữ nguyên)
                    session.setAttribute("makh", kh.getMakh());
                    session.setAttribute("hoten", kh.getHoten());
                    session.setAttribute("tendn", kh.getTendn());
                    session.setAttribute("username", kh.getTendn());
                    session.setAttribute("isLoggedIn", true);

                    // Chuyển hướng về trang chủ
                    String returnTo = request.getParameter("returnTo");
                    if (returnTo != null && !returnTo.isEmpty()) {
                        response.sendRedirect(returnTo);
                    } else {
                        response.sendRedirect("trangchuServlet"); // Thay thế menusachServlet thành trangchuServlet theo yêu cầu
                    }
                    return;
                    
                } else { // Đăng nhập thất bại (Sai UN/PASS)
                    
                    // Bổ sung 2: Tăng số lần thử sai
                    loginAttempts++;
                    session.setAttribute("loginAttempts", loginAttempts);
                    
                    request.setAttribute("error", "Sai tên đăng nhập hoặc mật khẩu!");
                    request.setAttribute("username", username);
                    rds.forward(request, response);
                    return;
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
                rds.forward(request, response);
                return;
            }
        }
        
        // 4. CHẠY LẦN ĐẦU (Giữ nguyên)
        else {
            rds.forward(request, response); 
        }
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
