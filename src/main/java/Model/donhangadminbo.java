package Model;

import java.util.ArrayList;

public class donhangadminbo {
    private donhangadmindao dao = new donhangadmindao();
    
    // Lấy tất cả đơn hàng với filter
    public ArrayList<donhangadmin> getDonHangAll(Integer trangthai, String search) throws Exception {
        return dao.getDonHangAll(trangthai, search);
    }
    
    // Lấy đơn hàng chưa xác nhận
    public ArrayList<donhangadmin> getDonHangChuaXacNhan() throws Exception {
        return dao.getDonHangChuaXacNhan();
    }
    
    // Lấy đơn hàng chờ xác nhận
    public ArrayList<donhangadmin> getDonHangChoXacNhan() throws Exception {
        return dao.getDonHangChoXacNhan();
    }
    
    // Lấy đơn hàng chờ giao hàng
    public ArrayList<donhangadmin> getDonHangChoGiaoHang() throws Exception {
        return dao.getDonHangChoGiaoHang();
    }
    
    // Xóa đơn hàng
    public int xoaDonHang(long maHoaDon) throws Exception {
        return dao.xoaDonHang(maHoaDon);
    }
    
    // Xác nhận đơn hàng
    public int xacNhanDonHang(long maHoaDon) throws Exception {
        return dao.xacNhanDonHang(maHoaDon);
    }
    
    // Hoàn tất đơn hàng
    public int hoanTatDonHang(long maHoaDon) throws Exception {
        return dao.hoanTatDonHang(maHoaDon);
    }
    
    // Lấy chi tiết đơn hàng
    public ArrayList<chitietdonhang> getChiTietDonHang(long maHoaDon) throws Exception {
        return dao.getChiTietDonHang(maHoaDon);
    }
}