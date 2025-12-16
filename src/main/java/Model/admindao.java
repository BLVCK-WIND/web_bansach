package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class admindao {
    
    // Kiểm tra đăng nhập admin
    public admin ktdangnhap(String username, String password) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT * FROM Admin WHERE username = ? AND pass = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, username);
        cmd.setString(2, password);
        
        ResultSet rs = cmd.executeQuery();
        admin ad = null;
        
        if (rs.next()) {
            long maadmin = rs.getLong("maadmin");
            String hoten = rs.getString("hoten");
            String diachi = rs.getString("diachi");
            String sodt = rs.getString("sodt");
            String email = rs.getString("email");
            String user = rs.getString("username");
            String pass = rs.getString("pass");
            
            ad = new admin(maadmin, hoten, diachi, sodt, email, user, pass);
        }
        
        rs.close();
        kn.cn.close();
        return ad;
    }
    
    // Lấy thông tin admin theo username
    public admin getAdminByUsername(String username) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT * FROM Admin WHERE username = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, username);
        
        ResultSet rs = cmd.executeQuery();
        admin ad = null;
        
        if (rs.next()) {
            long maadmin = rs.getLong("maadmin");
            String hoten = rs.getString("hoten");
            String diachi = rs.getString("diachi");
            String sodt = rs.getString("sodt");
            String email = rs.getString("email");
            String user = rs.getString("username");
            String pass = rs.getString("pass");
            
            ad = new admin(maadmin, hoten, diachi, sodt, email, user, pass);
        }
        
        rs.close();
        kn.cn.close();
        return ad;
    }
}