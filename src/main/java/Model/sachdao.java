package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class sachdao {
    // Lấy tất cả sách
    public ArrayList<sach> getSach() throws Exception {
        ArrayList<sach> ds = new ArrayList<sach>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        String sql = "SELECT * FROM sach";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        while(rs.next()) {
            String masach = rs.getString("masach");
            String tensach = rs.getString("tensach");
            String tacgia = rs.getString("tacgia");
            long soluong = rs.getLong("soluong");
            long gia = rs.getLong("gia");
            String anh = rs.getString("anh");
            String maloai = rs.getString("maloai");
            ds.add(new sach(masach, tensach, tacgia, soluong, gia, anh, maloai));
        }
        rs.close();
        kn.cn.close();
        return ds;
    }
    
 // Lấy sách mới (30 ngày gần nhất)
    public ArrayList<sach> getSachMoi() throws Exception {
        ArrayList<sach> ds = new ArrayList<sach>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Lấy sách được thêm trong 30 ngày gần đây, sắp xếp mới nhất lên đầu
        String sql = "SELECT * FROM sach " +
                    "WHERE NgayNhap >= DATEADD(day, -30, GETDATE()) " +
                    "ORDER BY NgayNhap DESC";
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        ResultSet rs = cmd.executeQuery();
        
        while(rs.next()) {
            String masach = rs.getString("masach");
            String tensach = rs.getString("tensach");
            String tacgia = rs.getString("tacgia");
            long soluong = rs.getLong("soluong");
            long gia = rs.getLong("gia");
            String anh = rs.getString("anh");
            String maloai = rs.getString("maloai");
            ds.add(new sach(masach, tensach, tacgia, soluong, gia, anh, maloai));
        }
        
        rs.close();
        kn.cn.close();
        return ds;
    }
    
    // Lấy sách theo mã
    public sach getSachByMa(String masach) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT * FROM sach WHERE masach = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, masach);
        ResultSet rs = cmd.executeQuery();
        
        sach s = null;
        if(rs.next()) {
            s = new sach(
                rs.getString("masach"),
                rs.getString("tensach"),
                rs.getString("tacgia"),
                rs.getLong("soluong"),
                rs.getLong("gia"),
                rs.getString("anh"),
                rs.getString("maloai")
            );
        }
        
        rs.close();
        kn.cn.close();
        return s;
    }
    
    // Tìm kiếm sách với filter
    public ArrayList<sach> timKiemSach(String keyword, String maloai) throws Exception {
        ArrayList<sach> ds = new ArrayList<sach>();
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        StringBuilder sql = new StringBuilder("SELECT * FROM sach WHERE 1=1");
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (tensach LIKE ? OR tacgia LIKE ? OR masach LIKE ?)");
        }
        
        if (maloai != null && !maloai.trim().isEmpty()) {
            sql.append(" AND maloai = ?");
        }
        
        sql.append(" ORDER BY masach");
        
        PreparedStatement cmd = kn.cn.prepareStatement(sql.toString());
        
        int paramIndex = 1;
        if (keyword != null && !keyword.trim().isEmpty()) {
            String searchParam = "%" + keyword.trim() + "%";
            cmd.setString(paramIndex++, searchParam);
            cmd.setString(paramIndex++, searchParam);
            cmd.setString(paramIndex++, searchParam);
        }
        
        if (maloai != null && !maloai.trim().isEmpty()) {
            cmd.setString(paramIndex++, maloai);
        }
        
        ResultSet rs = cmd.executeQuery();
        
        while(rs.next()) {
            ds.add(new sach(
                rs.getString("masach"),
                rs.getString("tensach"),
                rs.getString("tacgia"),
                rs.getLong("soluong"),
                rs.getLong("gia"),
                rs.getString("anh"),
                rs.getString("maloai")
            ));
        }
        
        rs.close();
        kn.cn.close();
        return ds;
    }
    
    // Thêm sách mới
    public int themSach(sach s) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "INSERT INTO sach(masach, tensach, tacgia, soluong, gia, anh, maloai, NgayNhap, sotap) " +
                    "VALUES(?, ?, ?, ?, ?, ?, ?, GETDATE(), '1')";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, s.getMaSach());
        cmd.setString(2, s.getTenSach());
        cmd.setString(3, s.getTacGia());
        cmd.setLong(4, s.getSoLuong());
        cmd.setLong(5, s.getGia());
        cmd.setString(6, s.getAnh());
        cmd.setString(7, s.getMaLoai());
        
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }
    
    // Sửa sách
    public int suaSach(sach s) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "UPDATE sach SET tensach = ?, tacgia = ?, soluong = ?, " +
                    "gia = ?, anh = ?, maloai = ? WHERE masach = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, s.getTenSach());
        cmd.setString(2, s.getTacGia());
        cmd.setLong(3, s.getSoLuong());
        cmd.setLong(4, s.getGia());
        cmd.setString(5, s.getAnh());
        cmd.setString(6, s.getMaLoai());
        cmd.setString(7, s.getMaSach());
        
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }
    
    // Xóa sách
    public int xoaSach(String masach) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Xóa chi tiết hóa đơn trước
        String sql1 = "DELETE FROM ChiTietHoaDon WHERE MaSach = ?";
        PreparedStatement cmd1 = kn.cn.prepareStatement(sql1);
        cmd1.setString(1, masach);
        cmd1.executeUpdate();
        
        // Xóa sách
        String sql2 = "DELETE FROM sach WHERE masach = ?";
        PreparedStatement cmd2 = kn.cn.prepareStatement(sql2);
        cmd2.setString(1, masach);
        int kq = cmd2.executeUpdate();
        
        kn.cn.close();
        return kq;
    }
    
    // Kiểm tra mã sách đã tồn tại chưa
    public boolean kiemTraMaSachTonTai(String masach) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT COUNT(*) as total FROM sach WHERE masach = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, masach);
        ResultSet rs = cmd.executeQuery();
        
        boolean tonTai = false;
        if(rs.next()) {
            tonTai = rs.getInt("total") > 0;
        }
        
        rs.close();
        kn.cn.close();
        return tonTai;
    }
    /**
     * Giảm số lượng sách trong kho
     * @param maSach - Mã sách cần trừ
     * @param soLuong - Số lượng cần trừ
     * @return true nếu thành công, false nếu không đủ hàng
     */
    public boolean giamSoLuong(String maSach, long soLuong) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Kiểm tra số lượng còn lại
        String sqlCheck = "SELECT soluong FROM SACH WHERE masach = ?";
        PreparedStatement cmdCheck = kn.cn.prepareStatement(sqlCheck);
        cmdCheck.setString(1, maSach);
        ResultSet rs = cmdCheck.executeQuery();
        
        long soLuongHienTai = 0;
        if (rs.next()) {
            soLuongHienTai = rs.getLong("soluong");
        }
        rs.close();
        cmdCheck.close();
        
        // Nếu không đủ hàng
        if (soLuongHienTai < soLuong) {
            kn.cn.close();
            return false;
        }
        
        // Trừ số lượng
        String sqlUpdate = "UPDATE SACH SET soluong = soluong - ? WHERE masach = ?";
        PreparedStatement cmdUpdate = kn.cn.prepareStatement(sqlUpdate);
        cmdUpdate.setLong(1, soLuong);
        cmdUpdate.setString(2, maSach);
        cmdUpdate.executeUpdate();
        cmdUpdate.close();
        
        kn.cn.close();
        return true;
    }
    
    /**
     * Tăng số lượng sách trong kho (hoàn trả khi hủy đơn)
     * @param maSach - Mã sách cần hoàn
     * @param soLuong - Số lượng cần hoàn
     */
    public void tangSoLuong(String maSach, long soLuong) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "UPDATE SACH SET soluong = soluong + ? WHERE masach = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, soLuong);
        cmd.setString(2, maSach);
        cmd.executeUpdate();
        
        cmd.close();
        kn.cn.close();
    }
    
    /**
     * Kiểm tra số lượng sách còn trong kho
     * @param maSach - Mã sách cần kiểm tra
     * @return Số lượng còn lại
     */
    public long kiemTraSoLuong(String maSach) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT soluong FROM SACH WHERE masach = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, maSach);
        ResultSet rs = cmd.executeQuery();
        
        long soLuong = 0;
        if (rs.next()) {
            soLuong = rs.getLong("soluong");
        }
        
        rs.close();
        cmd.close();
        kn.cn.close();
        
        return soLuong;
    }
    
}