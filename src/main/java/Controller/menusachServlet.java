package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.loaibo;
import Model.sach;
import Model.sachbo;

/**
 * Servlet implementation class menusachServlet
 */
@WebServlet("/menusachServlet")
public class menusachServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int ITEMS_PER_PAGE = 9;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public menusachServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			request.setCharacterEncoding("utf-8");
			response.setCharacterEncoding("utf-8");
			// xử lý username
			HttpSession session = request.getSession(false);
            String username = null;
            String hoten = null;
            boolean isLoggedIn = false;
            
            if (session != null && session.getAttribute("username") != null) {
    			username = (String) session.getAttribute("username");
    			hoten = (String) session.getAttribute("hoten");
    			isLoggedIn = true;
    		}            
            // Gửi thông tin đăng nhập sang JSP
            request.setAttribute("username", username);
    		request.setAttribute("hoten", hoten);
    		request.setAttribute("isLoggedIn", isLoggedIn);
            // hết xử lý
			loaibo lbo = new loaibo();
			request.setAttribute("dsloai", lbo.getLoai());
			sachbo sbo = new sachbo();
			ArrayList<sach> ds = sbo.getSach();
			String maloai = request.getParameter("ml");
			String key = request.getParameter("txttk");
			if (maloai != null)
				ds = sbo.timTheodanhmuc(maloai);
			else if (key != null)
				ds = sbo.timSach(key);
			
			// === XỬ LÝ PHÂN TRANG ===
			int totalItems = ds.size();
			int totalPages = (int) Math.ceil((double) totalItems / ITEMS_PER_PAGE);
			
			// Lấy trang hiện tại từ parameter
			String pageParam = request.getParameter("page");
			int currentPage = 1;
			if (pageParam != null) {
				try {
					currentPage = Integer.parseInt(pageParam);
					if (currentPage < 1) currentPage = 1;
					if (currentPage > totalPages && totalPages > 0) currentPage = totalPages;
				} catch (NumberFormatException e) {
					currentPage = 1;
				}
			}
			
			// Tính toán index bắt đầu và kết thúc
			int startIndex = (currentPage - 1) * ITEMS_PER_PAGE;
			int endIndex = Math.min(startIndex + ITEMS_PER_PAGE, totalItems);
			
			// Lấy danh sách sách cho trang hiện tại
			ArrayList<sach> dssach = new ArrayList<>();
			if (totalItems > 0) {
				for (int i = startIndex; i < endIndex; i++) {
					dssach.add(ds.get(i));
				}
			}
			// Gửi dữ liệu sang JSP
			request.setAttribute("dssach", dssach);
			request.setAttribute("currentPage", currentPage);
			request.setAttribute("totalPages", totalPages);
			request.setAttribute("totalItems", totalItems);
			request.setAttribute("maloai", maloai);
			request.setAttribute("key", key);
			request.getRequestDispatcher("menusach.jsp").forward(request, response);
		} catch (Exception e) {
		    // Rất quan trọng: In lỗi ra console server
		    e.printStackTrace(); 
		    
		    // Thêm thông báo lỗi vào request và chuyển tiếp đến một trang lỗi thân thiện hơn
		    request.setAttribute("error_message", "Đã xảy ra lỗi hệ thống khi tải dữ liệu. Vui lòng thử lại sau. Chi tiết: " + e.getMessage());
		    request.getRequestDispatcher("error.jsp").forward(request, response); // Bạn cần tạo trang error.jsp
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
