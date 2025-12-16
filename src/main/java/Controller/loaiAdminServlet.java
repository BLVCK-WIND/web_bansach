package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.loai;
import Model.loaibo;

/**
 * Servlet implementation class loaiAdminServlet
 */
@WebServlet("/loaiAdminServlet")
public class loaiAdminServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public loaiAdminServlet() {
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
            
            // Kiểm tra đăng nhập admin
            HttpSession session = request.getSession(false);
            Boolean adminLoggedIn = (Boolean) session.getAttribute("adminLoggedIn");
            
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
            
            // Lấy action từ URL (them, sua, xoa, hoặc mặc định là xem danh sách)
            String action = request.getParameter("action");
            if (action == null) {
                action = "list"; // Mặc định hiển thị danh sách
            }
            
            loaibo lbo = new loaibo();
            
            switch (action) {
                case "list":
                    // Hiển thị danh sách loại
                    xemDanhSach(request, response, lbo);
                    break;
                    
                case "showAdd":
                    // Hiển thị form thêm loại
                    request.getRequestDispatcher("themloaiAdmin.jsp").forward(request, response);
                    break;
                    
                case "add":
                    // Xử lý thêm loại
                    themLoai(request, response, lbo);
                    break;
                    
                case "showEdit":
                    // Hiển thị form sửa loại
                    hienThiFormSua(request, response, lbo);
                    break;
                    
                case "edit":
                    // Xử lý sửa loại
                    suaLoai(request, response, lbo);
                    break;
                    
                case "delete":
                    // Xử lý xóa loại
                    xoaLoai(request, response, lbo);
                    break;
                    
                default:
                    xemDanhSach(request, response, lbo);
                    break;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error_message", "Đã xảy ra lỗi: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
    
    // XEM DANH SÁCH LOẠI
    private void xemDanhSach(HttpServletRequest request, HttpServletResponse response, loaibo lbo) 
            throws Exception {
        ArrayList<loai> dsLoai = lbo.getLoai();
        request.setAttribute("dsLoai", dsLoai);
        request.getRequestDispatcher("dsloaiAdmin.jsp").forward(request, response);
    }
    
    // THÊM LOẠI MỚI
    private void themLoai(HttpServletRequest request, HttpServletResponse response, loaibo lbo) 
            throws Exception {
        String maloai = request.getParameter("maloai");
        String tenloai = request.getParameter("tenloai");
        
        // Validate dữ liệu
        if (maloai == null || maloai.trim().isEmpty() || 
            tenloai == null || tenloai.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng điền đầy đủ thông tin!");
            request.setAttribute("maloai", maloai);
            request.setAttribute("tenloai", tenloai);
            request.getRequestDispatcher("themloaiAdmin.jsp").forward(request, response);
            return;
        }
        
        maloai = maloai.trim();
        tenloai = tenloai.trim();
        
        // Kiểm tra mã loại đã tồn tại chưa
        if (lbo.kiemTraMaLoaiTonTai(maloai)) {
            request.setAttribute("error", "Mã loại '" + maloai + "' đã tồn tại!");
            request.setAttribute("maloai", maloai);
            request.setAttribute("tenloai", tenloai);
            request.getRequestDispatcher("themloaiAdmin.jsp").forward(request, response);
            return;
        }
        
        // Thêm loại vào database
        int kq = lbo.themLoai(maloai, tenloai);
        
        if (kq > 0) {
            // Thành công → Redirect về danh sách với thông báo
            HttpSession session = request.getSession();
            session.setAttribute("success_message", "Thêm loại '" + tenloai + "' thành công!");
            response.sendRedirect("loaiAdminServlet");
        } else {
            request.setAttribute("error", "Thêm loại thất bại!");
            request.setAttribute("maloai", maloai);
            request.setAttribute("tenloai", tenloai);
            request.getRequestDispatcher("themloaiAdmin.jsp").forward(request, response);
        }
    }
    
    // HIỂN THỊ FORM SỬA
    private void hienThiFormSua(HttpServletRequest request, HttpServletResponse response, loaibo lbo) 
            throws Exception {
        String maloai = request.getParameter("maloai");
        
        if (maloai == null || maloai.trim().isEmpty()) {
            response.sendRedirect("loaiAdminServlet");
            return;
        }
        
        loai l = lbo.getLoaiByMa(maloai);
        
        if (l == null) {
            HttpSession session = request.getSession();
            session.setAttribute("error_message", "Không tìm thấy loại có mã: " + maloai);
            response.sendRedirect("loaiAdminServlet");
            return;
        }
        
        request.setAttribute("loai", l);
        request.getRequestDispatcher("sualoaiAdmin.jsp").forward(request, response);
    }
    
    // SỬA LOẠI
    private void suaLoai(HttpServletRequest request, HttpServletResponse response, loaibo lbo) 
            throws Exception {
        String maloai = request.getParameter("maloai");
        String tenloai = request.getParameter("tenloai");
        
        // Validate dữ liệu
        if (maloai == null || maloai.trim().isEmpty() || 
            tenloai == null || tenloai.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng điền đầy đủ thông tin!");
            loai l = new loai(maloai, tenloai);
            request.setAttribute("loai", l);
            request.getRequestDispatcher("sualoaiAdmin.jsp").forward(request, response);
            return;
        }
        
        tenloai = tenloai.trim();
        
        // Cập nhật loại trong database
        int kq = lbo.suaLoai(maloai, tenloai);
        
        if (kq > 0) {
            HttpSession session = request.getSession();
            session.setAttribute("success_message", "Cập nhật loại '" + tenloai + "' thành công!");
            response.sendRedirect("loaiAdminServlet");
        } else {
            request.setAttribute("error", "Cập nhật loại thất bại!");
            loai l = new loai(maloai, tenloai);
            request.setAttribute("loai", l);
            request.getRequestDispatcher("sualoaiAdmin.jsp").forward(request, response);
        }
    }
    
    // XÓA LOẠI
    private void xoaLoai(HttpServletRequest request, HttpServletResponse response, loaibo lbo) 
            throws Exception {
        String maloai = request.getParameter("maloai");
        
        if (maloai == null || maloai.trim().isEmpty()) {
            response.sendRedirect("loaiAdminServlet");
            return;
        }
        
        // Lấy thông tin loại để hiển thị thông báo
        loai l = lbo.getLoaiByMa(maloai);
        String tenloai = (l != null) ? l.getTenLoai() : maloai;
        
        // Đếm số sách thuộc loại này
        int soSach = lbo.demSoSachTheoLoai(maloai);
        
        // Xóa loại (và tất cả sách thuộc loại đó)
        int kq = lbo.xoaLoai(maloai);
        
        HttpSession session = request.getSession();
        if (kq > 0) {
            if (soSach > 0) {
                session.setAttribute("warning_message", 
                    "Đã xóa loại '" + tenloai + "' và " + soSach + " sách thuộc loại này!");
            } else {
                session.setAttribute("success_message", 
                    "Đã xóa loại '" + tenloai + "' thành công!");
            }
        } else {
            session.setAttribute("error_message", "Xóa loại thất bại!");
        }
        
        response.sendRedirect("loaiAdminServlet");
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
