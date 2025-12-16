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

@WebServlet("/adminXacNhanDonServlet")
public class adminXacNhanDonServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public adminXacNhanDonServlet() {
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
            String action = request.getParameter("action");
            
            // Xử lý các action
            if ("xoa".equals(action)) {
                long maHoaDon = Long.parseLong(request.getParameter("mahd"));
                dhbo.xoaDonHang(maHoaDon);
                request.setAttribute("message", "Đã xóa đơn hàng #" + maHoaDon);
                
            } else if ("xacnhan".equals(action)) {
                long maHoaDon = Long.parseLong(request.getParameter("mahd"));
                dhbo.xacNhanDonHang(maHoaDon);
                request.setAttribute("message", "Đã xác nhận đơn hàng #" + maHoaDon);
                
            } else if ("hoanttat".equals(action)) {
                long maHoaDon = Long.parseLong(request.getParameter("mahd"));
                dhbo.hoanTatDonHang(maHoaDon);
                request.setAttribute("message", "Đơn hàng #" + maHoaDon + " đã hoàn tất");
                
            } else if ("xemchitiet".equals(action)) {
                long maHoaDon = Long.parseLong(request.getParameter("mahd"));
                ArrayList<chitietdonhang> chiTiet = dhbo.getChiTietDonHang(maHoaDon);
                request.setAttribute("chiTietDonHang", chiTiet);
                request.setAttribute("maHoaDonChiTiet", maHoaDon);
            }
            
            // Lấy danh sách đơn hàng theo trạng thái
            ArrayList<donhangadmin> dsChuaXacNhan = dhbo.getDonHangChuaXacNhan();
            ArrayList<donhangadmin> dsChoXacNhan = dhbo.getDonHangChoXacNhan();
            ArrayList<donhangadmin> dsChoGiaoHang = dhbo.getDonHangChoGiaoHang();
            
            request.setAttribute("dsChuaXacNhan", dsChuaXacNhan);
            request.setAttribute("dsChoXacNhan", dsChoXacNhan);
            request.setAttribute("dsChoGiaoHang", dsChoGiaoHang);
            
            request.getRequestDispatcher("adminxacnhandon.jsp").forward(request, response);
            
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