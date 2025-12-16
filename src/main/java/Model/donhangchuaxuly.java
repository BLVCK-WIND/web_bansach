package Model;

import java.util.Date;

// Class dùng cho trang xác nhận đơn hàng và danh sách đơn hàng
public class donhangchuaxuly {
    private long maHoaDon;
    private String hoten;
    private String diachi;
    private String sodt;
    private Date ngayMua;
    private int soluongsp;  // Số lượng sản phẩm khác nhau
    private long tongtien;
    
    public donhangchuaxuly(long maHoaDon, String hoten, String diachi, String sodt, 
                           Date ngayMua, int soluongsp, long tongtien) {
        this.maHoaDon = maHoaDon;
        this.hoten = hoten;
        this.diachi = diachi;
        this.sodt = sodt;
        this.ngayMua = ngayMua;
        this.soluongsp = soluongsp;
        this.tongtien = tongtien;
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

    public Date getNgayMua() {
        return ngayMua;
    }

    public void setNgayMua(Date ngayMua) {
        this.ngayMua = ngayMua;
    }

    public int getSoluongsp() {
        return soluongsp;
    }

    public void setSoluongsp(int soluongsp) {
        this.soluongsp = soluongsp;
    }

    public long getTongtien() {
        return tongtien;
    }

    public void setTongtien(long tongtien) {
        this.tongtien = tongtien;
    }
}