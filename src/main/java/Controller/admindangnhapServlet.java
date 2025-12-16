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

import Model.admin;
import Model.admindao;

@WebServlet("/admindangnhapServlet")
public class admindangnhapServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public admindangnhapServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        
        // Xử lý đăng xuất
        String action = request.getParameter("action");
        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.removeAttribute("adminLoggedIn");
                session.removeAttribute("adminUsername");
                session.removeAttribute("adminHoten");
                session.removeAttribute("adminMaadmin");
                session.removeAttribute("adminLoginAttempts");
            }
            response.sendRedirect("admindangnhapServlet");
            return;
        }
        
        RequestDispatcher rds = request.getRequestDispatcher("admindangnhap.jsp");
        HttpSession session = request.getSession(true);
        
        // Khởi tạo biến đếm số lần đăng nhập sai
        Integer loginAttempts = (Integer) session.getAttribute("adminLoginAttempts");
        if (loginAttempts == null) {
            loginAttempts = 0;
            session.setAttribute("adminLoginAttempts", loginAttempts);
        }

        // Xử lý đăng nhập
        String username = request.getParameter("txtun");
        String password = request.getParameter("txtpass");

        if (username != null && password != null) {
            // Kiểm tra điều kiện trống
            if (username.trim().isEmpty() || password.trim().isEmpty()) {
                request.setAttribute("error", "Vui lòng điền đầy đủ thông tin");
                rds.forward(request, response);
                return;
            }

            // Xử lý CAPTCHA nếu đạt ngưỡng 3 lần sai
            if (loginAttempts >= 3) {
                
                // B1: Lấy thông tin CAPTCHA do SimpleCaptchaServlet đã lưu vào Session
                nl.captcha.Captcha captcha = (nl.captcha.Captcha) session.getAttribute(nl.captcha.Captcha.NAME);
                String captchaAnswer = request.getParameter("txtCaptcha"); // Tên input field mới
                
                // B2: Kiểm tra CAPTCHA
                if (captcha == null || captchaAnswer == null || !captcha.isCorrect(captchaAnswer)) {
                    // CAPTCHA sai
                    loginAttempts++; // Tăng số lần thử sai
                    session.setAttribute("adminLoginAttempts", loginAttempts);
                    request.setAttribute("error", "Sai mã CAPTCHA hoặc tên đăng nhập/mật khẩu.");
                    request.setAttribute("username", username);
                    rds.forward(request, response);
                    return;
                }
                // Nếu CAPTCHA đúng, code chạy tiếp xuống phần kiểm tra DB
            }
            
            // Kiểm tra đăng nhập từ CSDL
            try {
                admindao addao = new admindao();
                admin ad = addao.ktdangnhap(username, password);

                if (ad != null) {
                    // Đăng nhập thành công, RESET số lần thử
                    session.setAttribute("adminLoginAttempts", 0);
                    
                    // Lưu thông tin admin vào Session
                    session.setAttribute("adminMaadmin", ad.getMaadmin());
                    session.setAttribute("adminHoten", ad.getHoten());
                    session.setAttribute("adminUsername", ad.getUsername());
                    session.setAttribute("adminLoggedIn", true);

                    // Chuyển hướng về trang chủ admin
                    response.sendRedirect("adminServlet");
                    return;
                    
                } else {
                    // Đăng nhập thất bại
                    loginAttempts++;
                    session.setAttribute("adminLoginAttempts", loginAttempts);
                    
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
        } else {
            rds.forward(request, response); 
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}