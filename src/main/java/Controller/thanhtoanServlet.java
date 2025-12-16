package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Model.chitiethoadondao;
import Model.giohang;
import Model.giohangbo;
import Model.hoadondao;
import Model.sachdao;

@WebServlet("/thanhtoanServlet")
public class thanhtoanServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public thanhtoanServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");

        // 1️⃣ KIỂM TRA ĐĂNG NHẬP
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("makh") == null) {
            response.sendRedirect("dangnhapServlet?returnTo=giohangServlet");
            return;
        }

        // 2️⃣ LẤY THÔNG TIN KHÁCH HÀNG TỪ SESSION
        Long makh = (Long) session.getAttribute("makh");
        String hoten = (String) session.getAttribute("hoten");
        String tendn = (String) session.getAttribute("tendn");

        // 3️⃣ LẤY GIỎ HÀNG TỪ SESSION
        giohangbo gh = (giohangbo) session.getAttribute("gh");
        
        if (gh == null || !gh.hasCheckedItems()) {
            request.setAttribute("error", "Giỏ hàng trống hoặc bạn chưa chọn sản phẩm nào!");
            request.getRequestDispatcher("giohangServlet").forward(request, response);
            return;
        }

        try {
            // 4️⃣ KIỂM TRA SỐ LƯỢNG TỒN KHO TRƯỚC KHI ĐẶT HÀNG
            sachdao sachDao = new sachdao();
            
            for (giohang item : gh.getds()) {
                if (item.isChecked()) {
                    long soLuongTonKho = sachDao.kiemTraSoLuong(item.getMasach());
                    
                    if (soLuongTonKho < item.getSoluong()) {
                        request.setAttribute("error", 
                            "Sản phẩm '" + item.getTensach() + "' chỉ còn " + soLuongTonKho + " sản phẩm trong kho!");
                        request.getRequestDispatcher("giohangServlet").forward(request, response);
                        return;
                    }
                }
            }
            
            // 5️⃣ TÍNH TỔNG TIỀN TRƯỚC KHI XÓA
            long tongTien = gh.tongTienChecked();
            
            // 6️⃣ TẠO HÓA ĐƠN MỚI (damua=0, trangthai=0 - chưa xác nhận)
            hoadondao hdDao = new hoadondao();
            long maHoaDon = hdDao.insertHoaDon(makh);

            // 7️⃣ LƯU CHI TIẾT HÓA ĐƠN + TRỪ SỐ LƯỢNG TỒN KHO
            chitiethoadondao cthdDao = new chitiethoadondao();
            
            for (giohang item : gh.getds()) {
                if (item.isChecked()) {
                    // Lưu chi tiết hóa đơn
                    cthdDao.insertChiTiet(
                        maHoaDon, 
                        item.getMasach(), 
                        item.getSoluong()
                    );
                    
                    // ✅ TRỪ SỐ LƯỢNG TRONG KHO
                    boolean success = sachDao.giamSoLuong(item.getMasach(), item.getSoluong());
                    
                    if (!success) {
                        // Nếu có lỗi, có thể rollback hoặc xử lý
                        throw new Exception("Không đủ hàng trong kho cho sản phẩm: " + item.getTensach());
                    }
                }
            }

            // 8️⃣ CẬP NHẬT DAMUA = 1, TRANGTHAI = 1 (Khách đã xác nhận, chờ admin duyệt)
            hdDao.capnhatDaMua(maHoaDon);

            // 9️⃣ XÓA CÁC SẢN PHẨM ĐÃ THANH TOÁN KHỎI GIỎ HÀNG
            gh.xoaSachDaChon();
            session.setAttribute("gh", gh);

            // 🔟 LƯU THÔNG TIN ĐƠN HÀNG VÀO REQUEST ĐỂ HIỂN THỊ
            request.setAttribute("maHoaDon", maHoaDon);
            request.setAttribute("hoten", hoten);
            request.setAttribute("tendn", tendn);
            request.setAttribute("tongTien", tongTien);

            // 1️⃣1️⃣ CHUYỂN ĐẾN TRANG XÁC NHẬN THÀNH CÔNG
            request.getRequestDispatcher("xacnhanthanhtoan.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi khi thanh toán: " + e.getMessage());
            request.getRequestDispatcher("giohangServlet").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}