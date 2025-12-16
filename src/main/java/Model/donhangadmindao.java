package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class donhangadmindao {
    
    // ✅ Lấy tất cả đơn hàng với filter
    // CHỈ HIỂN THỊ ĐƠN ĐÃ ĐƯỢC KHÁCH XÁC NHẬN (damua = 1)
    // SẮP XẾP THEO THỨ TỰ: Chờ xác nhận (1) → Chờ giao (2) → Hoàn tất (3)
    public ArrayList<donhangadmin> getDonHangAll(Integer trangthai, String search) throws Exception {
        ArrayList<donhangadmin> ds = new ArrayList<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        StringBuilder sql = new StringBuilder(
            "SELECT hd.MaHoaDon, hd.makh, kh.hoten, kh.diachi, kh.sodt, " +
            "hd.NgayMua, hd.NgayXacNhan, " +
            "hd.damua, ISNULL(hd.trangthai, 0) as trangthai, " +
            "COUNT(ct.MaChiTietHD) as soluongsp, " +
            "SUM(ct.SoLuongMua * s.gia) as tongtien " +
            "FROM hoadon hd " +
            "INNER JOIN KhachHang kh ON hd.makh = kh.makh " +
            "INNER JOIN ChiTietHoaDon ct ON hd.MaHoaDon = ct.MaHoaDon " +
            "INNER JOIN sach s ON ct.MaSach = s.masach " +
            "WHERE hd.damua = 1 "  // ✅ CHỈ LẤY ĐƠN ĐÃ ĐƯỢC KHÁCH XÁC NHẬN
        );
        
        // Filter theo trạng thái
        if (trangthai != null) {
            sql.append("AND ISNULL(hd.trangthai, 0) = ? ");
        }
        
        // Tìm kiếm theo tên hoặc mã đơn
        if (search != null && !search.trim().isEmpty()) {
            sql.append("AND (kh.hoten LIKE ? OR CAST(hd.MaHoaDon AS VARCHAR) LIKE ?) ");
        }
        
        sql.append("GROUP BY hd.MaHoaDon, hd.makh, kh.hoten, kh.diachi, kh.sodt, " +
                  "hd.NgayMua, hd.NgayXacNhan, hd.damua, hd.trangthai " +
                  // ✅ SẮP XẾP THEO THỨ TỰ ƯU TIÊN:
                  // 1. Trạng thái (1 → 2 → 3)
                  // 2. Trong cùng trạng thái, đơn mới nhất lên trước
                  "ORDER BY ISNULL(hd.trangthai, 1) ASC, " +  // Trạng thái tăng dần
                  "ISNULL(hd.NgayXacNhan, hd.NgayMua) DESC");  // Ngày giảm dần
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql.toString());
        
        int paramIndex = 1;
        if (trangthai != null) {
            cmd.setInt(paramIndex++, trangthai);
        }
        if (search != null && !search.trim().isEmpty()) {
            String searchParam = "%" + search.trim() + "%";
            cmd.setString(paramIndex++, searchParam);
            cmd.setString(paramIndex++, searchParam);
        }
        
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            donhangadmin dh = new donhangadmin(
                rs.getLong("MaHoaDon"),
                rs.getLong("makh"),
                rs.getString("hoten"),
                rs.getString("diachi"),
                rs.getString("sodt"),
                rs.getDate("NgayMua"),
                rs.getDate("NgayXacNhan"),
                rs.getBoolean("damua"),
                rs.getInt("trangthai"),
                rs.getInt("soluongsp"),
                rs.getLong("tongtien")
            );
            ds.add(dh);
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        return ds;
    }
    
    // ❌ METHOD NÀY KHÔNG CÒN DÙNG - Không hiển thị đơn chưa xác nhận (damua=0)
    // Giữ lại để tương thích code cũ, nhưng sẽ return empty list
    public ArrayList<donhangadmin> getDonHangChuaXacNhan() throws Exception {
        // return getDonHangAll(0, null);  // ← CODE CŨ
        return new ArrayList<>();  // ✅ Return empty - không hiển thị nữa
    }
    
    // Lấy đơn hàng chờ xác nhận (trangthai = 1)
    public ArrayList<donhangadmin> getDonHangChoXacNhan() throws Exception {
        return getDonHangAll(1, null);
    }
    
    // Lấy đơn hàng chờ giao hàng (trangthai = 2)
    public ArrayList<donhangadmin> getDonHangChoGiaoHang() throws Exception {
        return getDonHangAll(2, null);
    }
    
    // Xóa đơn hàng
    public int xoaDonHang(long maHoaDon) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Xóa chi tiết trước
        String sqlCT = "DELETE FROM ChiTietHoaDon WHERE MaHoaDon = ?";
        PreparedStatement cmdCT = kn.cn.prepareStatement(sqlCT);
        cmdCT.setLong(1, maHoaDon);
        cmdCT.executeUpdate();
        cmdCT.close();
        
        // Xóa hóa đơn
        String sql = "DELETE FROM hoadon WHERE MaHoaDon = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        
        int kq = cmd.executeUpdate();
        cmd.close();
        kn.cn.close();
        return kq;
    }
    
    // Xác nhận đơn hàng (chuyển từ chờ xác nhận -> chờ giao hàng)
    public int xacNhanDonHang(long maHoaDon) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "UPDATE hoadon SET trangthai = 2 WHERE MaHoaDon = ? AND trangthai = 1";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        
        int kq = cmd.executeUpdate();
        cmd.close();
        kn.cn.close();
        return kq;
    }
    
    // Hoàn tất đơn hàng (chuyển từ chờ giao hàng -> hoàn tất)
    public int hoanTatDonHang(long maHoaDon) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "UPDATE hoadon SET trangthai = 3 WHERE MaHoaDon = ? AND trangthai = 2";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        
        int kq = cmd.executeUpdate();
        cmd.close();
        kn.cn.close();
        return kq;
    }
    
    // Lấy chi tiết đơn hàng để hiển thị
    public ArrayList<chitietdonhang> getChiTietDonHang(long maHoaDon) throws Exception {
        ArrayList<chitietdonhang> ds = new ArrayList<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT ct.MaChiTietHD, ct.MaHoaDon, ct.MaSach, s.tensach, " +
                    "s.gia, ct.SoLuongMua, s.anh " +
                    "FROM ChiTietHoaDon ct " +
                    "INNER JOIN sach s ON ct.MaSach = s.masach " +
                    "WHERE ct.MaHoaDon = ?";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            chitietdonhang ct = new chitietdonhang(
                rs.getLong("MaChiTietHD"),
                rs.getLong("MaHoaDon"),
                rs.getString("MaSach"),
                rs.getString("tensach"),
                rs.getLong("gia"),
                rs.getLong("SoLuongMua"),
                rs.getString("anh")
            );
            ds.add(ct);
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        return ds;
    }
}