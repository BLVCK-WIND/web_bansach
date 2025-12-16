package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Date;

public class donhangdao {
    
    // ✅ Lấy đơn hàng HÔM NAY - dựa vào NgayXacNhan (ngày khách xác nhận mua)
    public ArrayList<donhanginfo> getDonHangHomNay() throws Exception {
        HashMap<Long, donhanginfo> mapDonHang = new HashMap<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT hd.MaHoaDon, kh.hoten, kh.diachi, kh.sodt, s.tensach, " +
                     "ct.SoLuongMua, s.gia " +
                     "FROM hoadon hd " +
                     "INNER JOIN KhachHang kh ON hd.makh = kh.makh " +
                     "INNER JOIN ChiTietHoaDon ct ON hd.MaHoaDon = ct.MaHoaDon " +
                     "INNER JOIN sach s ON ct.MaSach = s.masach " +
                     "WHERE CONVERT(DATE, hd.NgayXacNhan) = CONVERT(DATE, GETDATE()) " + // ✅ Đổi từ NgayMua sang NgayXacNhan
                     "AND hd.damua = 1 " +
                     "AND hd.trangthai = 1 " +
                     "ORDER BY hd.MaHoaDon DESC, ct.MaChiTietHD";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            long maHoaDon = rs.getLong("MaHoaDon");
            String hoten = rs.getString("hoten");
            String diachi = rs.getString("diachi");
            String sodt = rs.getString("sodt");
            String tensach = rs.getString("tensach");
            int soluong = rs.getInt("SoLuongMua");
            long gia = rs.getLong("gia");
            
            if (!mapDonHang.containsKey(maHoaDon)) {
                donhanginfo donHang = new donhanginfo(maHoaDon, hoten, diachi, sodt);
                mapDonHang.put(maHoaDon, donHang);
            }
            
            mapDonHang.get(maHoaDon).themSanPham(tensach, soluong, gia);
        }
        
        rs.close();
        kn.cn.close();
        
        return new ArrayList<>(mapDonHang.values());
    }
    
    // ✅ Tính doanh thu hôm nay - CHỈ TÍNH ĐƠN ĐÃ HOÀN TẤT (trangthai = 3)
    // NGHIỆP VỤ: Doanh thu chỉ ghi nhận khi giao hàng thành công
    public long getDoanhThuHomNay() throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT ISNULL(SUM(ct.SoLuongMua * s.gia), 0) as total " +
                     "FROM hoadon hd " +
                     "INNER JOIN ChiTietHoaDon ct ON hd.MaHoaDon = ct.MaHoaDon " +
                     "INNER JOIN sach s ON ct.MaSach = s.masach " +
                     "WHERE CONVERT(DATE, hd.NgayXacNhan) = CONVERT(DATE, GETDATE()) " +
                     "AND hd.trangthai = 3";  // ✅ CHỈ TÍNH ĐƠN ĐÃ HOÀN TẤT
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        long total = 0;
        if (rs.next()) {
            total = rs.getLong("total");
        }
        
        rs.close();
        kn.cn.close();
        return total;
    }
    
    // ✅ Tính doanh thu tháng này - CHỈ TÍNH ĐƠN ĐÃ HOÀN TẤT (trangthai = 3)
    // NGHIỆP VỤ: Doanh thu chỉ ghi nhận khi giao hàng thành công
    public long getDoanhThuThang() throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT ISNULL(SUM(ct.SoLuongMua * s.gia), 0) as total " +
                     "FROM hoadon hd " +
                     "INNER JOIN ChiTietHoaDon ct ON hd.MaHoaDon = ct.MaHoaDon " +
                     "INNER JOIN sach s ON ct.MaSach = s.masach " +
                     "WHERE YEAR(hd.NgayXacNhan) = YEAR(GETDATE()) " +
                     "AND MONTH(hd.NgayXacNhan) = MONTH(GETDATE()) " +
                     "AND hd.trangthai = 3";  // ✅ CHỈ TÍNH ĐƠN ĐÃ HOÀN TẤT
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        long total = 0;
        if (rs.next()) {
            total = rs.getLong("total");
        }
        
        rs.close();
        kn.cn.close();
        return total;
    }
    
    // Lấy danh sách đơn hàng chưa xử lý
    public ArrayList<donhangchuaxuly> getDonHangChuaXuLy() throws Exception {
        ArrayList<donhangchuaxuly> ds = new ArrayList<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT hd.MaHoaDon, kh.hoten, kh.diachi, kh.sodt, hd.NgayMua, " +
                     "COUNT(ct.MaChiTietHD) as soluongsp, " +
                     "SUM(ct.SoLuongMua * s.gia) as tongtien " +
                     "FROM hoadon hd " +
                     "INNER JOIN KhachHang kh ON hd.makh = kh.makh " +
                     "INNER JOIN ChiTietHoaDon ct ON hd.MaHoaDon = ct.MaHoaDon " +
                     "INNER JOIN sach s ON ct.MaSach = s.masach " +
                     "WHERE hd.damua = 0 " +
                     "GROUP BY hd.MaHoaDon, kh.hoten, kh.diachi, kh.sodt, hd.NgayMua " +
                     "ORDER BY hd.NgayMua DESC";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            long maHoaDon = rs.getLong("MaHoaDon");
            String hoten = rs.getString("hoten");
            String diachi = rs.getString("diachi");
            String sodt = rs.getString("sodt");
            Date ngayMua = rs.getDate("NgayMua");
            int soluongsp = rs.getInt("soluongsp");
            long tongtien = rs.getLong("tongtien");
            
            ds.add(new donhangchuaxuly(maHoaDon, hoten, diachi, sodt, ngayMua, soluongsp, tongtien));
        }
        
        rs.close();
        kn.cn.close();
        return ds;
    }
    
    // Xác nhận đơn hàng (đánh dấu đã mua)
    public int xacNhanDonHang(long maHoaDon) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "UPDATE hoadon SET damua = 1 WHERE MaHoaDon = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }
    
    // Lấy danh sách đơn hàng đã xử lý
    public ArrayList<donhangchuaxuly> getDonHangDaXuLy() throws Exception {
        ArrayList<donhangchuaxuly> ds = new ArrayList<>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // ✅ Sử dụng NgayXacNhan để sắp xếp đơn đã xử lý
        String sql = "SELECT hd.MaHoaDon, kh.hoten, kh.diachi, kh.sodt, " +
                     "ISNULL(hd.NgayXacNhan, hd.NgayMua) as NgayMua, " + // ✅ Ưu tiên NgayXacNhan
                     "COUNT(ct.MaChiTietHD) as soluongsp, " +
                     "SUM(ct.SoLuongMua * s.gia) as tongtien " +
                     "FROM hoadon hd " +
                     "INNER JOIN KhachHang kh ON hd.makh = kh.makh " +
                     "INNER JOIN ChiTietHoaDon ct ON hd.MaHoaDon = ct.MaHoaDon " +
                     "INNER JOIN sach s ON ct.MaSach = s.masach " +
                     "WHERE hd.damua = 1 " +
                     "GROUP BY hd.MaHoaDon, kh.hoten, kh.diachi, kh.sodt, hd.NgayMua, hd.NgayXacNhan " +
                     "ORDER BY ISNULL(hd.NgayXacNhan, hd.NgayMua) DESC";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        while (rs.next()) {
            long maHoaDon = rs.getLong("MaHoaDon");
            String hoten = rs.getString("hoten");
            String diachi = rs.getString("diachi");
            String sodt = rs.getString("sodt");
            Date ngayMua = rs.getDate("NgayMua");
            int soluongsp = rs.getInt("soluongsp");
            long tongtien = rs.getLong("tongtien");
            
            ds.add(new donhangchuaxuly(maHoaDon, hoten, diachi, sodt, ngayMua, soluongsp, tongtien));
        }
        
        rs.close();
        kn.cn.close();
        return ds;
    }
    
    /**
     * Lấy doanh thu theo từng ngày trong tháng
     * @param thang - Tháng cần thống kê (1-12)
     * @param nam - Năm cần thống kê
     * @return Map<Ngày, DoanhThu> - Key là ngày trong tháng, Value là doanh thu
     */
    
}