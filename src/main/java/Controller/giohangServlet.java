package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import Model.giohangbo;
import Model.sachdao;

@WebServlet("/giohangServlet")
public class giohangServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public giohangServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        
        // Xử lý username
        HttpSession session = request.getSession(false);
        String username = null;
        String hoten = null;
        boolean isLoggedIn = false;
        
        if (session != null && session.getAttribute("username") != null) {
			username = (String) session.getAttribute("username");
			hoten = (String) session.getAttribute("hoten");
			isLoggedIn = true;
		}
        
        request.setAttribute("username", username);
		request.setAttribute("hoten", hoten);
		request.setAttribute("isLoggedIn", isLoggedIn);

        // Lấy session (tạo nếu chưa có)
        session = request.getSession();
        giohangbo gh = (giohangbo) session.getAttribute("gh");
        if (gh == null) {
            gh = new giohangbo();
            session.setAttribute("gh", gh);
        }

        String action = request.getParameter("action");
        
        // ========== XỬ LÝ CÁC ACTION (CÓ REDIRECT) ==========
        
        if ("add".equals(action)) {
            // ✅ KIỂM TRA TỒN KHO TRƯỚC KHI THÊM
            String masach = request.getParameter("ms");
            String tensach = request.getParameter("ts");
            String gia = request.getParameter("gia");
            String anh = request.getParameter("anh");
            
            if (masach != null && tensach != null && gia != null && anh != null) {
                try {
                    sachdao sachDao = new sachdao();
                    long soLuongTonKho = sachDao.kiemTraSoLuong(masach);
                    
                    // Kiểm tra số lượng hiện có trong giỏ
                    long soLuongDaCo = gh.getSoLuongTrongGio(masach);
                    
                    if (soLuongDaCo >= soLuongTonKho) {
                        // ❌ Đã đạt tối đa tồn kho
                        session.setAttribute("error", 
                            "Sản phẩm '" + tensach + "' chỉ còn " + soLuongTonKho + 
                            " cuốn trong kho. Bạn đã có " + soLuongDaCo + " cuốn trong giỏ hàng!");
                    } else {
                        // ✅ Còn đủ hàng, thêm vào giỏ
                        gh.them(masach, tensach, Long.parseLong(gia), anh);
                        session.setAttribute("gh", gh);
                        session.removeAttribute("error"); // Xóa lỗi cũ nếu có
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    session.setAttribute("error", "Lỗi khi kiểm tra tồn kho: " + e.getMessage());
                }
            }
            response.sendRedirect("giohangServlet");
            return;
            
        } else if ("xoa".equals(action)) {
            // Xóa sách
            String masach = request.getParameter("ms");
            gh.xoa(masach);
            session.setAttribute("gh", gh);
            response.sendRedirect("giohangServlet");
            return;
            
        } else if ("xoaAll".equals(action)) {
            // Xóa tất cả
            gh.xoaAll();
            session.setAttribute("gh", gh);
            response.sendRedirect("giohangServlet");
            return;
            
        } else if ("xoaDaChon".equals(action)) {
            // Xóa sản phẩm đã chọn
            gh.xoaSachDaChon();
            session.setAttribute("gh", gh);
            response.sendRedirect("giohangServlet");
            return;
            
        } else if ("update".equals(action)) {
            // ✅ KIỂM TRA TỒN KHO KHI CẬP NHẬT SỐ LƯỢNG
            String masach = request.getParameter("ms");
            String sl = request.getParameter("sl");
            
            if (masach != null && sl != null) {
                try {
                    long soluongmoi = Long.parseLong(sl);
                    
                    // Kiểm tra tồn kho
                    sachdao sachDao = new sachdao();
                    long soLuongTonKho = sachDao.kiemTraSoLuong(masach);
                    
                    if (soluongmoi > soLuongTonKho) {
                        // ❌ Vượt tồn kho
                        session.setAttribute("error", 
                            "Sản phẩm này chỉ còn " + soLuongTonKho + " cuốn trong kho. " +
                            "Số lượng đã được điều chỉnh về " + soLuongTonKho + ".");
                        gh.capnhat(masach, soLuongTonKho); // Tự động điều chỉnh về max
                    } else {
                        // ✅ Đủ hàng
                        gh.capnhat(masach, soluongmoi);
                        session.removeAttribute("error");
                    }
                    
                    session.setAttribute("gh", gh);
                } catch (Exception e) {
                    e.printStackTrace();
                    session.setAttribute("error", "Lỗi khi cập nhật: " + e.getMessage());
                }
            }
            response.sendRedirect("giohangServlet");
            return;
            
        } else if ("toggleCheck".equals(action)) {
            // Toggle checkbox
            String masach = request.getParameter("ms");
            String checkedStr = request.getParameter("checked");
            if (masach != null && checkedStr != null) {
                boolean checked = Boolean.parseBoolean(checkedStr);
                gh.toggleCheck(masach, checked);
                session.setAttribute("gh", gh);
            }
            response.sendRedirect("giohangServlet");
            return;
        }
        
        // ========== HIỂN THỊ TRANG (KHÔNG CÓ ACTION) ==========
        request.getRequestDispatcher("giohang.jsp").forward(request, response);
    }
    

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}