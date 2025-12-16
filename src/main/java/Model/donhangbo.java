package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class donhangbo {
    donhangdao dhdao = new donhangdao();
    
    // Lấy đơn hàng hôm nay (để hiển thị trang chủ admin)
    public ArrayList<donhanginfo> getDonHangHomNay() throws Exception {
        return dhdao.getDonHangHomNay();
    }
    
    // Tính doanh thu hôm nay
    public long getDoanhThuHomNay() throws Exception {
        return dhdao.getDoanhThuHomNay();
    }
    
    // Tính doanh thu tháng này
    public long getDoanhThuThang() throws Exception {
        return dhdao.getDoanhThuThang();
    }
    
    // Lấy danh sách đơn hàng chưa xử lý
    public ArrayList<donhangchuaxuly> getDonHangChuaXuLy() throws Exception {
        return dhdao.getDonHangChuaXuLy();
    }
    
    // Xác nhận đơn hàng
    public int xacNhanDonHang(long maHoaDon) throws Exception {
        return dhdao.xacNhanDonHang(maHoaDon);
    }
    
    // Lấy danh sách đơn hàng đã xử lý
    public ArrayList<donhangchuaxuly> getDonHangDaXuLy() throws Exception {
        return dhdao.getDonHangDaXuLy();
    }
    
    public ArrayList<donhang> layDanhSachDonHang(long makh) throws Exception {
        ArrayList<donhang> dsDonHang = new ArrayList<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT * FROM HOADON WHERE makh = ? AND damua = 0 ORDER BY NgayMua DESC";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, makh);
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            donhang dh = new donhang();
            dh.setMaHoaDon(rs.getLong("MaHoaDon"));
            dh.setMakh(rs.getLong("makh"));
            dh.setNgayMua(rs.getDate("NgayMua"));
            dh.setDamua(rs.getBoolean("damua"));
            
            // Lấy chi tiết đơn hàng
            dh.setChiTiet(layChiTietDonHang(dh.getMaHoaDon()));
            dh.tinhTongTien();
            
            dsDonHang.add(dh);
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        
        return dsDonHang;
    }
    
    public donhang layDonHang(long maHoaDon) throws Exception {
        donhang dh = null;
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // ✅ Lấy cả NgayXacNhan
        String sql = "SELECT *, ISNULL(NgayXacNhan, NgayMua) as NgayHienThi FROM HOADON WHERE MaHoaDon = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        ResultSet rs = cmd.executeQuery();
        
        if (rs.next()) {
            dh = new donhang();
            dh.setMaHoaDon(rs.getLong("MaHoaDon"));
            dh.setMakh(rs.getLong("makh"));
            // ✅ Ưu tiên hiển thị NgayXacNhan nếu có, không thì dùng NgayMua
            dh.setNgayMua(rs.getDate("NgayHienThi"));
            dh.setDamua(rs.getBoolean("damua"));
            
            dh.setChiTiet(layChiTietDonHang(maHoaDon));
            dh.tinhTongTien();
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        
        return dh;
    }
    

    
    // Lấy chi tiết đơn hàng
    public ArrayList<chitietdonhang> layChiTietDonHang(long maHoaDon) throws Exception {
        ArrayList<chitietdonhang> dsChiTiet = new ArrayList<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT ct.*, s.tensach, s.gia, s.anh " +
                    "FROM CHITIETHOADON ct " +
                    "INNER JOIN SACH s ON ct.MaSach = s.masach " +
                    "WHERE ct.MaHoaDon = ?";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            // ✅ KIỂM TRA NULL
            String tenSach = rs.getString("tensach");
            String anh = rs.getString("anh");
            
            if (tenSach == null || anh == null) {
                System.err.println("⚠️ Cảnh báo: Sách " + rs.getString("MaSach") + 
                                 " thiếu thông tin trong đơn hàng " + maHoaDon);
                continue; // Bỏ qua sản phẩm lỗi
            }
            
            chitietdonhang ct = new chitietdonhang(
                rs.getLong("MaChiTietHD"),
                rs.getLong("MaHoaDon"),
                rs.getString("MaSach"),
                tenSach,
                rs.getLong("gia"),
                rs.getLong("SoLuongMua"),
                anh
            );
            dsChiTiet.add(ct);
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        
        return dsChiTiet;
    }
    
    // Xóa đơn hàng (KHÔNG hoàn trả - dùng cho đơn đã giao xong)
    public void xoaDonHang(long maHoaDon) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Xóa chi tiết trước
        String sqlCT = "DELETE FROM CHITIETHOADON WHERE MaHoaDon = ?";
        PreparedStatement cmdCT = kn.cn.prepareStatement(sqlCT);
        cmdCT.setLong(1, maHoaDon);
        cmdCT.executeUpdate();
        cmdCT.close();
        
        // Xóa hóa đơn
        String sqlHD = "DELETE FROM HOADON WHERE MaHoaDon = ?";
        PreparedStatement cmdHD = kn.cn.prepareStatement(sqlHD);
        cmdHD.setLong(1, maHoaDon);
        cmdHD.executeUpdate();
        cmdHD.close();
        
        kn.cn.close();
    }
    
    // XÓA ĐƠN HÀNG + HOÀN TRẢ SỐ LƯỢNG (private - dùng nội bộ)
    private void xoaDonHangVaHoanTra(long maHoaDon) throws Exception {
        // Lấy danh sách chi tiết để hoàn trả số lượng
        ArrayList<chitietdonhang> dsChiTiet = layChiTietDonHang(maHoaDon);
        
        // Hoàn trả số lượng về kho
        sachdao sachDao = new sachdao();
        for (chitietdonhang ct : dsChiTiet) {
            sachDao.tangSoLuong(ct.getMaSach(), ct.getSoLuongMua());
        }
        
        // Xóa đơn hàng (gọi method cũ)
        xoaDonHang(maHoaDon);
    }
    
    // XÓA ĐƠN HÀNG CÓ HOÀN TRẢ (public - dùng khi khách hủy đơn)
    public void xoaDonHangCoHoanTra(long maHoaDon) throws Exception {
        xoaDonHangVaHoanTra(maHoaDon);
    }
    
    // Xóa tất cả đơn hàng chưa xác nhận + HOÀN TRẢ SỐ LƯỢNG
    public void xoaTatCaDonHang(long makh) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Lấy danh sách đơn hàng cần xóa
        String sqlGetDH = "SELECT MaHoaDon FROM HOADON WHERE makh = ? AND damua = 0";
        PreparedStatement cmdGetDH = kn.cn.prepareStatement(sqlGetDH);
        cmdGetDH.setLong(1, makh);
        ResultSet rsDH = cmdGetDH.executeQuery();
        
        ArrayList<Long> dsMaHD = new ArrayList<>();
        while (rsDH.next()) {
            dsMaHD.add(rsDH.getLong("MaHoaDon"));
        }
        rsDH.close();
        cmdGetDH.close();
        kn.cn.close();
        
        // Xóa từng đơn hàng và hoàn trả số lượng
        for (Long maHD : dsMaHD) {
            xoaDonHangVaHoanTra(maHD);
        }
    }
    
    public long capNhatSoLuong(long maHoaDon, String maSach, long soLuongMoi) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Lấy số lượng cũ
        String sqlGetOld = "SELECT SoLuongMua FROM CHITIETHOADON WHERE MaHoaDon = ? AND MaSach = ?";
        PreparedStatement cmdGetOld = kn.cn.prepareStatement(sqlGetOld);
        cmdGetOld.setLong(1, maHoaDon);
        cmdGetOld.setString(2, maSach);
        ResultSet rsOld = cmdGetOld.executeQuery();
        
        long soLuongCu = 0;
        if (rsOld.next()) {
            soLuongCu = rsOld.getLong("SoLuongMua");
        }
        rsOld.close();
        cmdGetOld.close();
        kn.cn.close();
        
        // Tính chênh lệch
        long chenhLech = soLuongMoi - soLuongCu;
        
        // ✅ Biến lưu số lượng thực tế được cập nhật
        long soLuongThucTe = soLuongMoi;
        
        // Cập nhật tồn kho
        sachdao sachDao = new sachdao();
        if (chenhLech > 0) {
            // Kiểm tra tồn kho trước
            long tonKho = sachDao.kiemTraSoLuong(maSach);
            
            if (tonKho < chenhLech) {
                // ❌ Không đủ hàng - Điều chỉnh về số lượng tối đa có thể
                soLuongThucTe = soLuongCu + tonKho;
                chenhLech = tonKho;
            }
            
            if (chenhLech > 0) {
                boolean success = sachDao.giamSoLuong(maSach, chenhLech);
                if (!success) {
                    throw new Exception("Không đủ hàng trong kho!");
                }
            }
        } else if (chenhLech < 0) {
            // Giảm số lượng đặt -> Hoàn trả vào kho
            sachDao.tangSoLuong(maSach, Math.abs(chenhLech));
        }
        
        // Cập nhật số lượng thực tế trong chi tiết hóa đơn
        ketnoi kn2 = new ketnoi();
        kn2.ketnoi();
        
        String sql = "UPDATE CHITIETHOADON SET SoLuongMua = ? WHERE MaHoaDon = ? AND MaSach = ?";
        PreparedStatement cmd = kn2.cn.prepareStatement(sql);
        cmd.setLong(1, soLuongThucTe);
        cmd.setLong(2, maHoaDon);
        cmd.setString(3, maSach);
        cmd.executeUpdate();
        
        cmd.close();
        kn2.cn.close();
        
        // ✅ TRẢ VỀ SỐ LƯỢNG THỰC TẾ
        return soLuongThucTe;
    }
    
    /**
     * Lấy danh sách đơn hàng theo trạng thái
     * @param makh - Mã khách hàng
     * @param trangThai - Trạng thái: 
     *                    0 = Chưa xác nhận (damua=0, trangthai=0)
     *                    1 = Chờ xác nhận (damua=1, trangthai=1) 
     *                    2 = Đang giao hàng (trangthai=2)
     *                    3 = Đã hoàn tất (trangthai=3)
     * @return Danh sách đơn hàng
     */
    public ArrayList<donhang> layDanhSachDonHangTheoTrangThai(long makh, Integer trangThai) throws Exception {
        ArrayList<donhang> dsDonHang = new ArrayList<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql;
        if (trangThai == null || trangThai == 0) {
            // Tab 1: Chưa xác nhận - hiển thị tất cả vì chưa có NgayXacNhan
            sql = "SELECT *, NgayMua as NgayHienThi FROM HOADON WHERE makh = ? AND damua = 0 AND trangthai = 0 ORDER BY NgayMua DESC";
        } else if (trangThai == 1) {
            // Tab 2: Chờ xác nhận - ưu tiên NgayXacNhan
            sql = "SELECT *, ISNULL(NgayXacNhan, NgayMua) as NgayHienThi FROM HOADON WHERE makh = ? AND damua = 1 AND trangthai = 1 ORDER BY ISNULL(NgayXacNhan, NgayMua) DESC";
        } else {
            // Tab 3, 4: Đang giao/Hoàn tất - ưu tiên NgayXacNhan
            sql = "SELECT *, ISNULL(NgayXacNhan, NgayMua) as NgayHienThi FROM HOADON WHERE makh = ? AND trangthai = ? ORDER BY ISNULL(NgayXacNhan, NgayMua) DESC";
        }
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, makh);
        if (trangThai != null && trangThai > 1) {
            cmd.setInt(2, trangThai);
        }
        
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            donhang dh = new donhang();
            dh.setMaHoaDon(rs.getLong("MaHoaDon"));
            dh.setMakh(rs.getLong("makh"));
            // ✅ Sử dụng NgayHienThi (đã xử lý logic ưu tiên)
            dh.setNgayMua(rs.getDate("NgayHienThi"));
            dh.setDamua(rs.getBoolean("damua"));
            
            dh.setChiTiet(layChiTietDonHang(dh.getMaHoaDon()));
            dh.tinhTongTien();
            
            dsDonHang.add(dh);
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        
        return dsDonHang;
    }

    /**
     * Xóa một sản phẩm khỏi đơn hàng + HOÀN TRẢ SỐ LƯỢNG
     * @param maHoaDon - Mã hóa đơn
     * @param maSach - Mã sách cần xóa
     */
    public void xoaSanPhamKhoiDonHang(long maHoaDon, String maSach) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Lấy số lượng cần hoàn trả
        String sqlGetSL = "SELECT SoLuongMua FROM CHITIETHOADON WHERE MaHoaDon = ? AND MaSach = ?";
        PreparedStatement cmdGetSL = kn.cn.prepareStatement(sqlGetSL);
        cmdGetSL.setLong(1, maHoaDon);
        cmdGetSL.setString(2, maSach);
        ResultSet rsSL = cmdGetSL.executeQuery();
        
        long soLuongCanHoan = 0;
        if (rsSL.next()) {
            soLuongCanHoan = rsSL.getLong("SoLuongMua");
        }
        rsSL.close();
        cmdGetSL.close();
        
        // Đếm số sản phẩm còn lại trong đơn hàng
        String sqlCount = "SELECT COUNT(*) as total FROM CHITIETHOADON WHERE MaHoaDon = ?";
        PreparedStatement cmdCount = kn.cn.prepareStatement(sqlCount);
        cmdCount.setLong(1, maHoaDon);
        ResultSet rsCount = cmdCount.executeQuery();
        
        int soSanPham = 0;
        if (rsCount.next()) {
            soSanPham = rsCount.getInt("total");
        }
        rsCount.close();
        cmdCount.close();
        kn.cn.close();
        
        // ✅ HOÀN TRẢ SỐ LƯỢNG VỀ KHO
        sachdao sachDao = new sachdao();
        sachDao.tangSoLuong(maSach, soLuongCanHoan);
        
        // Nếu chỉ còn 1 sản phẩm thì xóa luôn đơn hàng
        if (soSanPham <= 1) {
            xoaDonHang(maHoaDon); // Chỉ xóa, không hoàn trả vì đã hoàn ở trên
        } else {
            // Xóa sản phẩm
            ketnoi kn2 = new ketnoi();
            kn2.ketnoi();
            
            String sql = "DELETE FROM CHITIETHOADON WHERE MaHoaDon = ? AND MaSach = ?";
            PreparedStatement cmd = kn2.cn.prepareStatement(sql);
            cmd.setLong(1, maHoaDon);
            cmd.setString(2, maSach);
            cmd.executeUpdate();
            cmd.close();
            
            kn2.cn.close();
        }
    }
    
    /**
     * TỰ ĐỘNG XÓA ĐƠN HÀNG CHƯA XÁC NHẬN QUÁ 30 NGÀY + HOÀN TRẢ SỐ LƯỢNG
     * @param makh - Mã khách hàng
     */
    public void xoaDonHangQuaHan(long makh) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Lấy danh sách đơn hàng chưa xác nhận quá 30 ngày
        String sql = "SELECT MaHoaDon FROM HOADON " +
                    "WHERE makh = ? " +
                    "AND damua = 0 " +
                    "AND trangthai = 0 " +
                    "AND DATEDIFF(DAY, NgayMua, GETDATE()) > 30";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, makh);
        ResultSet rs = cmd.executeQuery();
        
        ArrayList<Long> dsMaHD = new ArrayList<>();
        while (rs.next()) {
            dsMaHD.add(rs.getLong("MaHoaDon"));
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        
        // Xóa từng đơn hàng và hoàn trả số lượng
        for (Long maHD : dsMaHD) {
            xoaDonHangVaHoanTra(maHD);
        }
    }
    
}