package Model;

import java.util.Date;

public class donhangadmin {
    private long maHoaDon;
    private long makh;
    private String hoten;
    private String diachi;
    private String sodt;
    private Date ngayMua;
    private Date ngayXacNhan;
    private boolean damua;
    private int trangthai;
    private int soluongsp;
    private long tongtien;
    
    public donhangadmin() {
    }
    
    public donhangadmin(long maHoaDon, long makh, String hoten, String diachi, 
                       String sodt, Date ngayMua, Date ngayXacNhan, boolean damua, 
                       int trangthai, int soluongsp, long tongtien) {
        this.maHoaDon = maHoaDon;
        this.makh = makh;
        this.hoten = hoten;
        this.diachi = diachi;
        this.sodt = sodt;
        this.ngayMua = ngayMua;
        this.ngayXacNhan = ngayXacNhan;
        this.damua = damua;
        this.trangthai = trangthai;
        this.soluongsp = soluongsp;
        this.tongtien = tongtien;
    }

    // Getters and Setters
    public long getMaHoaDon() {
        return maHoaDon;
    }

    public void setMaHoaDon(long maHoaDon) {
        this.maHoaDon = maHoaDon;
    }

    public long getMakh() {
        return makh;
    }

    public void setMakh(long makh) {
        this.makh = makh;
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

    public Date getNgayXacNhan() {
        return ngayXacNhan;
    }

    public void setNgayXacNhan(Date ngayXacNhan) {
        this.ngayXacNhan = ngayXacNhan;
    }
    
    // ✅ Method tiện ích: Lấy ngày hiển thị (ưu tiên NgayXacNhan, không có thì dùng NgayMua)
    public Date getNgayHienThi() {
        if (ngayXacNhan != null) {
            return ngayXacNhan;
        }
        return ngayMua;
    }

    public boolean isDamua() {
        return damua;
    }

    public void setDamua(boolean damua) {
        this.damua = damua;
    }

    public int getTrangthai() {
        return trangthai;
    }

    public void setTrangthai(int trangthai) {
        this.trangthai = trangthai;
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
    
    // ✅ Helper method để lấy text trạng thái
    public String getTrangthaiText() {
        switch (trangthai) {
            case 0: return "Chưa xác nhận";
            case 1: return "Chờ xác nhận";
            case 2: return "Chờ giao hàng";
            case 3: return "Hoàn tất";
            default: return "Không xác định";
        }
    }
    
    // ✅ Helper method để lấy CSS class cho badge
    public String getTrangthaiClass() {
        switch (trangthai) {
            case 0: return "bg-secondary";
            case 1: return "bg-warning";
            case 2: return "bg-info";
            case 3: return "bg-success";
            default: return "bg-dark";
        }
    }
}