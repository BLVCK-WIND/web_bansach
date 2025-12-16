package Model;

import java.util.ArrayList;

public class donhanginfo {
	// Class đại diện cho MỘT ĐƠN HÀNG với nhiều sản phẩm
	    private long maHoaDon;
	    private String hoten;
	    private String diachi;
	    private String sodt;
	    private ArrayList<ChiTietSanPham> danhSachSanPham; // Danh sách sản phẩm trong đơn
	    private long tongTien;
	    
	    public donhanginfo(long maHoaDon, String hoten, String diachi, String sodt) {
	        this.maHoaDon = maHoaDon;
	        this.hoten = hoten;
	        this.diachi = diachi;
	        this.sodt = sodt;
	        this.danhSachSanPham = new ArrayList<>();
	        this.tongTien = 0;
	    }
	    
	    // Thêm sản phẩm vào đơn hàng
	    public void themSanPham(String tensach, int soluong, long gia) {
	        danhSachSanPham.add(new ChiTietSanPham(tensach, soluong, gia));
	        tongTien += (soluong * gia);
	    }

	    public long getMaHoaDon() {
	        return maHoaDon;
	    }

	    public void setMaHoaDon(long maHoaDon) {
	        this.maHoaDon = maHoaDon;
	    }

	    public String getHoten() {
	        return hoten;
	    }

	    public void setHoten(String hoten) {
	        this.hoten = hoten;
	    }

	    public String getDiachi() {
	        return diachi;
	    }

	    public void setDiachi(String diachi) {
	        this.diachi = diachi;
	    }

	    public String getSodt() {
	        return sodt;
	    }

	    public void setSodt(String sodt) {
	        this.sodt = sodt;
	    }

	    public ArrayList<ChiTietSanPham> getDanhSachSanPham() {
	        return danhSachSanPham;
	    }

	    public void setDanhSachSanPham(ArrayList<ChiTietSanPham> danhSachSanPham) {
	        this.danhSachSanPham = danhSachSanPham;
	    }

	    public long getTongTien() {
	        return tongTien;
	    }

	    public void setTongTien(long tongTien) {
	        this.tongTien = tongTien;
	    }
	    
	    // Inner class cho chi tiết sản phẩm
	    public static class ChiTietSanPham {
	        private String tensach;
	        private int soluong;
	        private long gia;
	        
	        public ChiTietSanPham(String tensach, int soluong, long gia) {
	            this.tensach = tensach;
	            this.soluong = soluong;
	            this.gia = gia;
	        }

	        public String getTensach() {
	            return tensach;
	        }

	        public void setTensach(String tensach) {
	            this.tensach = tensach;
	        }

	        public int getSoluong() {
	            return soluong;
	        }

	        public void setSoluong(int soluong) {
	            this.soluong = soluong;
	        }

	        public long getGia() {
	            return gia;
	        }

	        public void setGia(long gia) {
	            this.gia = gia;
	        }
	        
	        public long getThanhTien() {
	            return soluong * gia;
	        }
	    }
}
