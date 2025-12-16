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

@WebServlet("/xacnhanServlet")
public class xacnhanServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    public xacnhanServlet() {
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

        // 2️⃣ LẤY THÔNG TIN KHÁCH HÀNG
        Long makh = (Long) session.getAttribute("makh");
        String hoten = (String) session.getAttribute("hoten");
        String tendn = (String) session.getAttribute("tendn");

        // 3️⃣ LẤY GIỎ HÀNG
        giohangbo gh = (giohangbo) session.getAttribute("gh");
        
        if (gh == null || !gh.hasCheckedItems()) {
            request.setAttribute("error", "Giỏ hàng trống hoặc bạn chưa chọn sản phẩm nào!");
            request.getRequestDispatcher("giohangServlet").forward(request, response);
            return;
        }

        // 4️⃣ XỬ LÝ ACTION
        String action = request.getParameter("action");
        
        if ("xacnhan".equals(action)) {
            // XÁC NHẬN THANH TOÁN
            try {
                // ✅ KIỂM TRA VÀ TỰ ĐỘNG ĐIỀU CHỈNH SỐ LƯỢNG
                sachdao sachDao = new sachdao();
                boolean coSanPhamVuotTonKho = false;
                StringBuilder errorMsg = new StringBuilder();
                
                for (giohang item : gh.getds()) {
                    if (item.isChecked()) {
                        long soLuongTonKho = sachDao.kiemTraSoLuong(item.getMasach());
                        
                        if (soLuongTonKho < item.getSoluong()) {
                            // ❌ VƯỢT TỒN KHO
                            coSanPhamVuotTonKho = true;
                            
                            // Thêm thông báo lỗi
                            errorMsg.append(String.format(
                                "• Sản phẩm '%s': Bạn đang đặt %d cuốn, nhưng chỉ còn %d cuốn trong kho. " +
                                "Số lượng đã được tự động điều chỉnh về %d cuốn.<br>",
                                item.getTensach(),
                                item.getSoluong(),
                                soLuongTonKho,
                                soLuongTonKho
                            ));
                            
                            // ✅ TỰ ĐỘNG ĐIỀU CHỈNH SỐ LƯỢNG VỀ MAX
                            gh.capnhat(item.getMasach(), soLuongTonKho);
                        }
                    }
                }
                
                // Nếu có sản phẩm vượt tồn kho
                if (coSanPhamVuotTonKho) {
                    // Lưu giỏ hàng đã điều chỉnh
                    session.setAttribute("gh", gh);
                    
                    // Hiển thị lỗi và quay lại trang xác nhận
                    request.setAttribute("error", errorMsg.toString());
                    request.setAttribute("autoAdjusted", true); // Đánh dấu đã tự động điều chỉnh
                    
                    // Tính lại tổng tiền sau khi điều chỉnh
                    long tongTien = gh.tongTienChecked();
                    request.setAttribute("hoten", hoten);
                    request.setAttribute("tendn", tendn);
                    request.setAttribute("tongTien", tongTien);
                    request.setAttribute("gh", gh);
                    
                    request.getRequestDispatcher("xacnhan.jsp").forward(request, response);
                    return;
                }
                
                // ✅ TẤT CẢ SẢN PHẨM ĐỦ HÀNG - TIẾN HÀNH TẠO ĐỚN
                long tongTien = gh.tongTienChecked();
                
                // Tạo hóa đơn mới
                hoadondao hdDao = new hoadondao();
                long maHoaDon = hdDao.insertHoaDon(makh);

                // Lưu chi tiết hóa đơn + Trừ số lượng
                chitiethoadondao cthdDao = new chitiethoadondao();
                
                for (giohang item : gh.getds()) {
                    if (item.isChecked()) {
                        cthdDao.insertChiTiet(
                            maHoaDon, 
                            item.getMasach(), 
                            item.getSoluong()
                        );
                        
                        // ✅ TRỪ SỐ LƯỢNG TRONG KHO
                        sachDao.giamSoLuong(item.getMasach(), item.getSoluong());
                    }
                }

                // Cập nhật DAMUA = 1, TRANGTHAI = 1
                hdDao.capnhatDaMua(maHoaDon);

                // Xóa các sản phẩm đã thanh toán khỏi giỏ hàng
                gh.xoaSachDaChon();
                session.setAttribute("gh", gh);

                // Lưu thông tin để hiển thị
                request.setAttribute("maHoaDon", maHoaDon);
                request.setAttribute("hoten", hoten);
                request.setAttribute("tendn", tendn);
                request.setAttribute("tongTien", tongTien);

                request.getRequestDispatcher("xacnhanthanhtoan.jsp").forward(request, response);
                
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Lỗi khi thanh toán: " + e.getMessage());
                request.getRequestDispatcher("xacnhan.jsp").forward(request, response);
            }
            
        } else if ("quayve".equals(action)) {
            // QUAY VỀ VÀ LƯU ĐƠN HÀNG CHƯA XÁC NHẬN
            try {
                // ✅ KIỂM TRA VÀ TỰ ĐỘNG ĐIỀU CHỈNH SỐ LƯỢNG
                sachdao sachDao = new sachdao();
                boolean coSanPhamVuotTonKho = false;
                StringBuilder errorMsg = new StringBuilder();
                
                for (giohang item : gh.getds()) {
                    if (item.isChecked()) {
                        long soLuongTonKho = sachDao.kiemTraSoLuong(item.getMasach());
                        
                        if (soLuongTonKho < item.getSoluong()) {
                            // ❌ VƯỢT TỒN KHO
                            coSanPhamVuotTonKho = true;
                            
                            errorMsg.append(String.format(
                                "• Sản phẩm '%s': Bạn đang đặt %d cuốn, nhưng chỉ còn %d cuốn trong kho. " +
                                "Số lượng đã được tự động điều chỉnh về %d cuốn.<br>",
                                item.getTensach(),
                                item.getSoluong(),
                                soLuongTonKho,
                                soLuongTonKho
                            ));
                            
                            // ✅ TỰ ĐỘNG ĐIỀU CHỈNH
                            gh.capnhat(item.getMasach(), soLuongTonKho);
                        }
                    }
                }
                
                // Nếu có điều chỉnh
                if (coSanPhamVuotTonKho) {
                    session.setAttribute("gh", gh);
                    request.setAttribute("error", errorMsg.toString());
                    request.setAttribute("autoAdjusted", true);
                    
                    long tongTien = gh.tongTienChecked();
                    request.setAttribute("hoten", hoten);
                    request.setAttribute("tendn", tendn);
                    request.setAttribute("tongTien", tongTien);
                    request.setAttribute("gh", gh);
                    
                    request.getRequestDispatcher("xacnhan.jsp").forward(request, response);
                    return;
                }
                
                // ✅ TẤT CẢ OK - LƯU ĐƠN HÀNG
                long tongTien = gh.tongTienChecked();
                
                hoadondao hdDao = new hoadondao();
                long maHoaDon = hdDao.insertHoaDon(makh);

                chitiethoadondao cthdDao = new chitiethoadondao();
                
                for (giohang item : gh.getds()) {
                    if (item.isChecked()) {
                        cthdDao.insertChiTiet(
                            maHoaDon, 
                            item.getMasach(), 
                            item.getSoluong()
                        );
                        
                        // ✅ TRỪ SỐ LƯỢNG TRONG KHO
                        sachDao.giamSoLuong(item.getMasach(), item.getSoluong());
                    }
                }

                // Xóa các sản phẩm đã chọn khỏi giỏ hàng
                gh.xoaSachDaChon();
                session.setAttribute("gh", gh);

                // Chuyển về trang sách
                response.sendRedirect("menusachServlet");
                
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Lỗi khi lưu đơn hàng: " + e.getMessage());
                request.getRequestDispatcher("xacnhan.jsp").forward(request, response);
            }
            
        } else {
            // HIỂN THỊ TRANG XÁC NHẬN
            // ✅ KIỂM TRA NGAY KHI VÀO TRANG XÁC NHẬN
            try {
                sachdao sachDao = new sachdao();
                boolean coSanPhamVuotTonKho = false;
                StringBuilder warningMsg = new StringBuilder();
                
                for (giohang item : gh.getds()) {
                    if (item.isChecked()) {
                        long soLuongTonKho = sachDao.kiemTraSoLuong(item.getMasach());
                        
                        if (soLuongTonKho < item.getSoluong()) {
                            coSanPhamVuotTonKho = true;
                            
                            warningMsg.append(String.format(
                                "• Sản phẩm '%s': Bạn đang đặt %d cuốn, nhưng chỉ còn %d cuốn trong kho. " +
                                "Số lượng đã được tự động điều chỉnh về %d cuốn.<br>",
                                item.getTensach(),
                                item.getSoluong(),
                                soLuongTonKho,
                                soLuongTonKho
                            ));
                            
                            gh.capnhat(item.getMasach(), soLuongTonKho);
                        }
                    }
                }
                
                if (coSanPhamVuotTonKho) {
                    session.setAttribute("gh", gh);
                    request.setAttribute("warning", warningMsg.toString());
                }
                
            } catch (Exception e) {
                e.printStackTrace();
            }
            
            long tongTien = gh.tongTienChecked();
            
            request.setAttribute("hoten", hoten);
            request.setAttribute("tendn", tendn);
            request.setAttribute("tongTien", tongTien);
            request.setAttribute("gh", gh);
            
            request.getRequestDispatcher("xacnhan.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}