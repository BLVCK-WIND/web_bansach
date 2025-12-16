package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class chitiethoadondao {
	public void insertChiTiet(long maHoaDon, String masach, long soluong) throws Exception{
		ketnoi kn = new ketnoi();
		kn.ketnoi();
		
		String sqlMax = "select isnull(max(MaChiTietHD), 0) + 1 from CHITIETHOADON";
		Statement st = kn.cn.createStatement();
		ResultSet rsMax = st.executeQuery(sqlMax);
		long nextMaCT = 1;
		if (rsMax.next()) nextMaCT = rsMax.getLong(1);
		
		String sql = "insert into CHITIETHOADON (MaChiTietHD, MaSach, SoLuongMua, MaHoaDon) values (?,?,?,?)";
		PreparedStatement cmd = kn.cn.prepareStatement(sql);
		cmd.setLong(1, nextMaCT);
		cmd.setString(2, masach);
		cmd.setLong(3, soluong);
		cmd.setLong(4, maHoaDon);
		
		cmd.executeUpdate();
		
		rsMax.close();
		st.close();
		cmd.close();
		kn.cn.close();
	}

}
