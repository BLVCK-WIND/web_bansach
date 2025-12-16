package Model;

import java.util.ArrayList;
import java.util.Date;


public class donhang {
    private long maHoaDon;
    private long makh;
    private Date ngayMua;
    private boolean damua;
    private ArrayList<chitietdonhang> chiTiet;
    private long tongTien;
    
    public donhang() {
        chiTiet = new ArrayList<>();
    }
    
    public donhang(long maHoaDon, long makh, Date ngayMua, boolean damua) {
        this.maHoaDon = maHoaDon;
        this.makh = makh;
        this.ngayMua = ngayMua;
        this.damua = damua;
        this.chiTiet = new ArrayList<>();
    }
    
    // Getters & Setters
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
    
    public Date getNgayMua() {
        return ngayMua;
    }
    
    public void setNgayMua(Date ngayMua) {
        this.ngayMua = ngayMua;
    }
    
    public boolean isDamua() {
        return damua;
    }
    
    public void setDamua(boolean damua) {
        this.damua = damua;
    }
    
    public ArrayList<chitietdonhang> getChiTiet() {
        return chiTiet;
    }
    
    public void setChiTiet(ArrayList<chitietdonhang> chiTiet) {
        this.chiTiet = chiTiet;
    }
    
    public long getTongTien() {
        return tongTien;
    }
    
    public void setTongTien(long tongTien) {
        this.tongTien = tongTien;
    }
    
    // Tính tổng tiền
    public void tinhTongTien() {
        tongTien = 0;
        for (chitietdonhang ct : chiTiet) {
            tongTien += ct.getThanhTien();
        }
    }
}