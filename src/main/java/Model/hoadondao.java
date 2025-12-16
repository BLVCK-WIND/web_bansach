package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class hoadondao {
    // 1️⃣ Tạo hóa đơn mới (damua = 0, trangthai = 0 - chưa xác nhận)
	public long insertHoaDon(long makh) throws Exception {
	    ketnoi kn = new ketnoi();
	    kn.ketnoi();

	    // Lấy mã hóa đơn kế tiếp
	    String sqlMax = "SELECT ISNULL(MAX(MaHoaDon), 0) + 1 FROM HOADON";
	    Statement st = kn.cn.createStatement();
	    ResultSet rsMax = st.executeQuery(sqlMax);
	    long nextMaHD = 1;
	    if (rsMax.next()) nextMaHD = rsMax.getLong(1);

	    // ✅ FIX: Lưu NgayMua = GETDATE() ngay khi tạo đơn
	    String sql = "INSERT INTO HOADON (MaHoaDon, makh, damua, trangthai, NgayMua) " +
	                 "VALUES (?, ?, 0, 0, GETDATE())";
	    PreparedStatement cmd = kn.cn.prepareStatement(sql);
	    cmd.setLong(1, nextMaHD);
	    cmd.setLong(2, makh);
	    cmd.executeUpdate();

	    rsMax.close();
	    st.close();
	    cmd.close();
	    kn.cn.close();

	    return nextMaHD;
	}
    
    // 2️⃣ Cập nhật damua = 1, trangthai = 1 + LƯU NgayXacNhan (khách đã xác nhận)
    public void capnhatDaMua(long maHoaDon) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // ✅ Cập nhật NgayXacNhan = thời điểm khách xác nhận mua
        String sql = "UPDATE HOADON SET damua = 1, trangthai = 1, NgayMua = GETDATE(), NgayXacNhan = GETDATE() WHERE MaHoaDon = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setLong(1, maHoaDon);
        cmd.executeUpdate();
        
        cmd.close();
        kn.cn.close();
    }
}