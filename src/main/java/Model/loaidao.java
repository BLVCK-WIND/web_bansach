package Model;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class loaidao {
//	public ArrayList<loai> getLoai() throws Exception{
//		ArrayList<loai> ds = new ArrayList<loai>();
//		ds.add(new loai("tin", "Cong nghe thong tin"));
//		ds.add(new loai("ly", "Vat ly"));
//		ds.add(new loai("hoa", "Hoa hoc"));
//		ds.add(new loai("sinh", "Sinh hoc"));
//		ds.add(new loai("toan", "Toan hoc"));
//		return ds;
//	}
	public ArrayList<loai> getLoai() throws Exception{
	    ArrayList<loai> ds= new ArrayList<loai>();
	    ketnoi kn = new ketnoi();
	    kn.ketnoi();
	    String sql="select * from loai";
	    PreparedStatement cmd= kn.cn.prepareStatement(sql);
	    ResultSet rs= cmd.executeQuery();
	    while(rs.next()) {
	        String maloai = rs.getString("maloai");
	        String tenloai= rs.getString("tenloai");        
	        ds.add(new loai(maloai, tenloai));
	    }
	    kn.cn.close();
	   
	    return ds;
	}
	
	// LẤY 1 LOẠI THEO MÃ
	public loai getLoaiByMa(String maloai) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT * FROM loai WHERE maloai = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, maloai);
        ResultSet rs = cmd.executeQuery();
        
        loai l = null;
        if(rs.next()) {
            String tenloai = rs.getString("tenloai");
            l = new loai(maloai, tenloai);
        }
        
        rs.close();
        kn.cn.close();
        return l;
    }
    
    // THÊM LOẠI MỚI
    public int themLoai(String maloai, String tenloai) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "INSERT INTO loai(maloai, tenloai) VALUES(?, ?)";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, maloai);
        cmd.setString(2, tenloai);
        
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }
    
    // SỬA LOẠI (chỉ sửa tên loại, không đổi mã)
    public int suaLoai(String maloai, String tenloai) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "UPDATE loai SET tenloai = ? WHERE maloai = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, tenloai);
        cmd.setString(2, maloai);
        
        int kq = cmd.executeUpdate();
        kn.cn.close();
        return kq;
    }
    
    // XÓA LOẠI (và tất cả sách thuộc loại đó)
    public int xoaLoai(String maloai) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        // Bước 1: Xóa chi tiết hóa đơn của các sách thuộc loại này
        String sql1 = "DELETE FROM ChiTietHoaDon WHERE MaSach IN " +
                      "(SELECT masach FROM sach WHERE maloai = ?)";
        PreparedStatement cmd1 = kn.cn.prepareStatement(sql1);
        cmd1.setString(1, maloai);
        cmd1.executeUpdate();
        
        // Bước 2: Xóa tất cả sách thuộc loại này
        String sql2 = "DELETE FROM sach WHERE maloai = ?";
        PreparedStatement cmd2 = kn.cn.prepareStatement(sql2);
        cmd2.setString(1, maloai);
        cmd2.executeUpdate();
        
        // Bước 3: Xóa loại
        String sql3 = "DELETE FROM loai WHERE maloai = ?";
        PreparedStatement cmd3 = kn.cn.prepareStatement(sql3);
        cmd3.setString(1, maloai);
        int kq = cmd3.executeUpdate();
        
        kn.cn.close();
        return kq;
    }
    
    // KIỂM TRA MÃ LOẠI ĐÃ TỒN TẠI CHƯA
    public boolean kiemTraMaLoaiTonTai(String maloai) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT COUNT(*) as total FROM loai WHERE maloai = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, maloai);
        ResultSet rs = cmd.executeQuery();
        
        boolean tonTai = false;
        if(rs.next()) {
            tonTai = rs.getInt("total") > 0;
        }
        
        rs.close();
        kn.cn.close();
        return tonTai;
    }
    
    // ĐẾM SỐ SÁCH THUỘC LOẠI
    public int demSoSachTheoLoai(String maloai) throws Exception {
        ketnoi kn = new ketnoi();
        kn.ketnoi();
        
        String sql = "SELECT COUNT(*) as total FROM sach WHERE maloai = ?";
        PreparedStatement cmd = kn.cn.prepareStatement(sql);
        cmd.setString(1, maloai);
        ResultSet rs = cmd.executeQuery();
        
        int soSach = 0;
        if(rs.next()) {
            soSach = rs.getInt("total");
        }
        
        rs.close();
        kn.cn.close();
        return soSach;
    }

}
