package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.chitietdonhang;
import Model.donhangadmin;
import Model.donhangadminbo;

@WebServlet("/adminDanhSachDonServlet")
public class adminDanhSachDonServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public adminDanhSachDonServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("utf-8");
            response.setCharacterEncoding("utf-8");
            
            // Kiểm tra đăng nhập admin
            HttpSession session = request.getSession(false);
            Boolean adminLoggedIn = (Boolean) session.getAttribute("adminLoggedIn");
            
            if (adminLoggedIn == null || !adminLoggedIn) {
                response.sendRedirect("admindangnhapServlet");
                return;
            }
            
            // Lấy thông tin admin
            String adminUsername = (String) session.getAttribute("adminUsername");
            String adminHoten = (String) session.getAttribute("adminHoten");
            request.setAttribute("adminUsername", adminUsername);
            request.setAttribute("adminHoten", adminHoten);
            request.setAttribute("adminLoggedIn", true);
            
            donhangadminbo dhbo = new donhangadminbo();
            
            // Lấy tham số filter
            String trangthaiStr = request.getParameter("trangthai");
            String search = request.getParameter("search");
            String action = request.getParameter("action");
            
            Integer trangthai = null;
            if (trangthaiStr != null && !trangthaiStr.isEmpty()) {
                trangthai = Integer.parseInt(trangthaiStr);
            }
            
            // Xử lý xem chi tiết
            if ("xemchitiet".equals(action)) {
                long maHoaDon = Long.parseLong(request.getParameter("mahd"));
                ArrayList<chitietdonhang> chiTiet = dhbo.getChiTietDonHang(maHoaDon);
                request.setAttribute("chiTietDonHang", chiTiet);
                request.setAttribute("maHoaDonChiTiet", maHoaDon);
            }
            
            // Lấy danh sách đơn hàng
            ArrayList<donhangadmin> dsDonHang = dhbo.getDonHangAll(trangthai, search);
            
            request.setAttribute("dsDonHang", dsDonHang);
            request.setAttribute("selectedTrangthai", trangthai);
            request.setAttribute("searchKeyword", search);
            
            request.getRequestDispatcher("admindanhsachdon.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error_message", "Đã xảy ra lỗi: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}