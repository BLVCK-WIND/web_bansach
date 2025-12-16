package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.donhangbo;
import Model.donhanginfo;

@WebServlet("/adminServlet")
public class adminServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public adminServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			request.setCharacterEncoding("utf-8");
			response.setCharacterEncoding("utf-8");
			
			// Kiểm tra đăng nhập admin
			HttpSession session = request.getSession(false);
			Boolean adminLoggedIn = (Boolean) session.getAttribute("adminLoggedIn");
			
			// Nếu chưa đăng nhập, chuyển về trang đăng nhập
			if (adminLoggedIn == null || !adminLoggedIn) {
				response.sendRedirect("admindangnhapServlet");
				return;
			}
			
			// Lấy thông tin admin từ session
            String adminUsername = (String) session.getAttribute("adminUsername");
            String adminHoten = (String) session.getAttribute("adminHoten");
            
            request.setAttribute("adminUsername", adminUsername);
            request.setAttribute("adminHoten", adminHoten);
            request.setAttribute("adminLoggedIn", true);
			
			// Lấy dữ liệu doanh thu và đơn hàng
			donhangbo dhbo = new donhangbo();
			
			// Tính doanh thu hôm nay
			long doanhThuHomNay = dhbo.getDoanhThuHomNay();
			request.setAttribute("doanhThuHomNay", doanhThuHomNay);
			
			// Tính doanh thu tháng này
			long doanhThuThang = dhbo.getDoanhThuThang();
			request.setAttribute("doanhThuThang", doanhThuThang);
			
			// Lấy danh sách đơn hàng trong ngày
			ArrayList<donhanginfo> dsDonHangHomNay = dhbo.getDonHangHomNay();
			request.setAttribute("dsDonHangHomNay", dsDonHangHomNay);
			
			request.getRequestDispatcher("admin.jsp").forward(request, response);
			
		} catch (Exception e) {
		    e.printStackTrace(); 
		    request.setAttribute("error_message", "Đã xảy ra lỗi hệ thống. Chi tiết: " + e.getMessage());
		    request.getRequestDispatcher("error.jsp").forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}