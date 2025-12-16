package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.chitiethoadondao;
import Model.chitietdonhang;
import Model.donhang;
import Model.donhangbo;
import Model.hoadondao;
import Model.sachdao;

@WebServlet("/donhangServlet")
public class donhangServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public donhangServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");

        // KIỂM TRA ĐĂNG NHẬP
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("makh") == null) {
            response.sendRedirect("dangnhapServlet?returnTo=donhangServlet");
            return;
        }

        Long makh = (Long) session.getAttribute("makh");
        String action = request.getParameter("action");
        String trangThaiStr = request.getParameter("tab");
        
        try {
            donhangbo dhbo = new donhangbo();
            
            if ("xoa".equals(action)) {
                // XÓA ĐƠN HÀNG
                String maHoaDonStr = request.getParameter("mahd");
                if (maHoaDonStr != null) {
                    long maHoaDon = Long.parseLong(maHoaDonStr);
                    dhbo.xoaDonHang(maHoaDon);
                }
                String redirectUrl = "donhangServlet";
                if (trangThaiStr != null) {
                    redirectUrl += "?tab=" + trangThaiStr;
                }
                response.sendRedirect(redirectUrl);
                return;
                
            } else if ("xoaSP".equals(action)) {
                // XÓA SẢN PHẨM KHỎI ĐƠN HÀNG
                String maHoaDonStr = request.getParameter("mahd");
                String maSach = request.getParameter("ms");
                
                if (maHoaDonStr != null && maSach != null) {
                    long maHoaDon = Long.parseLong(maHoaDonStr);
                    dhbo.xoaSanPhamKhoiDonHang(maHoaDon, maSach);
                }
                
                String redirectUrl = "donhangServlet";
                if (trangThaiStr != null) {
                    redirectUrl += "?tab=" + trangThaiStr;
                }
                response.sendRedirect(redirectUrl);
                return;
                
            } else if ("xoaAll".equals(action)) {
                // XÓA TẤT CẢ ĐƠN HÀNG CHƯA XÁC NHẬN
                dhbo.xoaTatCaDonHang(makh);
                response.sendRedirect("donhangServlet");
                return;
                
            } else if ("capnhat".equals(action)) {
                // ✅ CẬP NHẬT SỐ LƯỢNG + KIỂM TRA TỒN KHO
                String maHoaDonStr = request.getParameter("mahd");
                String maSach = request.getParameter("ms");
                String soLuongStr = request.getParameter("sl");
                
                if (maHoaDonStr != null && maSach != null && soLuongStr != null) {
                    long maHoaDon = Long.parseLong(maHoaDonStr);
                    long soLuongMoi = Long.parseLong(soLuongStr);
                    
                    // Lấy thông tin sản phẩm để hiển thị tên
                    donhang dh = dhbo.layDonHang(maHoaDon);
                    String tenSach = "";
                    for (chitietdonhang ct : dh.getChiTiet()) {
                        if (ct.getMaSach().equals(maSach)) {
                            tenSach = ct.getTenSach();
                            break;
                        }
                    }
                    
                    // Kiểm tra tồn kho
                    sachdao sachDao = new sachdao();
                    long soLuongTonKho = sachDao.kiemTraSoLuong(maSach);
                    
                    // Gọi hàm cập nhật (có kiểm tra tồn kho)
                    long soLuongThucTe = dhbo.capNhatSoLuong(maHoaDon, maSach, soLuongMoi);
                    
                    // Kiểm tra nếu số lượng bị điều chỉnh
                    if (soLuongThucTe < soLuongMoi) {
                        // ❌ BỊ ĐIỀU CHỈNH - Hiển thị lỗi
                        String errorMsg = String.format(
                            "Sản phẩm '%s' chỉ còn %d cuốn trong kho. " +
                            "Bạn đang đặt %d cuốn, nên số lượng đã được tự động điều chỉnh về %d cuốn.",
                            tenSach, soLuongThucTe, soLuongMoi, soLuongThucTe
                        );
                        session.setAttribute("error", errorMsg);
                    } else {
                        // ✅ THÀNH CÔNG
                        session.setAttribute("success", "Cập nhật số lượng thành công!");
                    }
                }
                
                String redirectUrl = "donhangServlet";
                if (trangThaiStr != null) {
                    redirectUrl += "?tab=" + trangThaiStr;
                }
                response.sendRedirect(redirectUrl);
                return;
                
            } else if ("xacnhan".equals(action)) {
                // XÁC NHẬN THANH TOÁN
                String maHoaDonStr = request.getParameter("mahd");
                if (maHoaDonStr != null) {
                    long maHoaDon = Long.parseLong(maHoaDonStr);
                    
                    // Cập nhật DAMUA = 1, TRANGTHAI = 1 (Đang giao)
                    hoadondao hdDao = new hoadondao();
                    hdDao.capnhatDaMua(maHoaDon);
                    
                    // Lấy thông tin để hiển thị
                    donhang dh = dhbo.layDonHang(maHoaDon);
                    String hoten = (String) session.getAttribute("hoten");
                    String tendn = (String) session.getAttribute("tendn");
                    
                    request.setAttribute("maHoaDon", maHoaDon);
                    request.setAttribute("hoten", hoten);
                    request.setAttribute("tendn", tendn);
                    request.setAttribute("tongTien", dh.getTongTien());
                    
                    request.getRequestDispatcher("xacnhanthanhtoan.jsp").forward(request, response);
                    return;
                }
                
            } else {
                // ✅ Tự động xóa đơn hàng chưa xác nhận quá 30 ngày
                dhbo.xoaDonHangQuaHan(makh);
                
                // HIỂN THỊ DANH SÁCH ĐƠN HÀNG THEO TRẠNG THÁI
                Integer trangThai = 0;
                if (trangThaiStr != null && !trangThaiStr.trim().isEmpty()) {
                    trangThai = Integer.parseInt(trangThaiStr);
                }
                
                ArrayList<donhang> dsDonHang = dhbo.layDanhSachDonHangTheoTrangThai(makh, trangThai);
                if (dsDonHang == null) {
                    dsDonHang = new ArrayList<>();
                    System.err.println("⚠️ Không lấy được danh sách đơn hàng cho makh=" + makh);
                }
                
                // ✅ Lấy thông báo từ session
                String error = (String) session.getAttribute("error");
                String success = (String) session.getAttribute("success");
                
                if (error != null) {
                    request.setAttribute("error", error);
                    session.removeAttribute("error");
                }
                
                if (success != null) {
                    request.setAttribute("success", success);
                    session.removeAttribute("success");
                }
                
                request.setAttribute("dsDonHang", dsDonHang);
                request.setAttribute("currentTab", String.valueOf(trangThai));
                request.getRequestDispatcher("donhang.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("donhang.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}