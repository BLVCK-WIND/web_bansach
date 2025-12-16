package Model;

public class chitietdonhang {
    private long maChiTietHD;
    private long maHoaDon;
    private String maSach;
    private String tenSach;
    private long gia;
    private long soLuongMua;
    private String anh;
    private long thanhTien;
    
    public chitietdonhang() {
    }
    
    public chitietdonhang(long maChiTietHD, long maHoaDon, String maSach, 
                         String tenSach, long gia, long soLuongMua, String anh) {
        this.maChiTietHD = maChiTietHD;
        this.maHoaDon = maHoaDon;
        this.maSach = maSach;
        this.tenSach = tenSach;
        this.gia = gia;
        this.soLuongMua = soLuongMua;
        this.anh = anh;
        this.thanhTien = gia * soLuongMua;
    }
    
    // Getters & Setters
    public long getMaChiTietHD() {
        return maChiTietHD;
    }
    
    public void setMaChiTietHD(long maChiTietHD) {
        this.maChiTietHD = maChiTietHD;
    }
    
    public long getMaHoaDon() {
        return maHoaDon;
    }
    
    public void setMaHoaDon(long maHoaDon) {
        this.maHoaDon = maHoaDon;
    }
    
    public String getMaSach() {
        return maSach;
    }
    
    public void setMaSach(String maSach) {
        this.maSach = maSach;
    }
    
    public String getTenSach() {
        return tenSach;
    }
    
    public void setTenSach(String tenSach) {
        this.tenSach = tenSach;
    }
    
    public long getGia() {
        return gia;
    }
    
    public void setGia(long gia) {
        this.gia = gia;
        this.thanhTien = gia * soLuongMua;
    }
    
    public long getSoLuongMua() {
        return soLuongMua;
    }
    
    public void setSoLuongMua(long soLuongMua) {
        this.soLuongMua = soLuongMua;
        this.thanhTien = gia * soLuongMua;
    }
    
    public String getAnh() {
        return anh;
    }
    
    public void setAnh(String anh) {
        this.anh = anh;
    }
    
    public long getThanhTien() {
        return thanhTien;
    }
    
    public void setThanhTien(long thanhTien) {
        this.thanhTien = thanhTien;
    }
}