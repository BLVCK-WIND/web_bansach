package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class khachhangdao {
		public khachhang ktdangnhap(String un, String pass) throws Exception{
		    ketnoi kn= new ketnoi();
		    kn.ketnoi();
		    String sql="select * from khachhang where tendn=? and pass=?";
		    PreparedStatement cmd= kn.cn.prepareStatement(sql);
		    cmd.setString(1, un);cmd.setString(2,pass);
		    ResultSet rs= cmd.executeQuery();
		    khachhang kh= null;
		    if(rs.next()) { //Dang nhap thanh cong
		        long makh=rs.getLong("makh");
		        String hoten=rs.getString("hoten");
		        String diachi=rs.getString("diachi");
		        String sodt=rs.getString("sodt");
		        String email=rs.getString("email");
		        String tendn=rs.getString("tendn");
		        kh = new khachhang(makh, hoten, diachi, sodt, email, tendn, pass);
		    }
		    rs.close();
		    kn.cn.close();
		    return kh;
		}
}

