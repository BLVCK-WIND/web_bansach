package Model;

import java.util.ArrayList;

public class loaibo {
    loaidao ldao = new loaidao();
    
    // Lấy danh sách loại
    public ArrayList<loai> getLoai() throws Exception {
        return ldao.getLoai();
    }
    
    // Lấy 1 loại theo mã
    public loai getLoaiByMa(String maloai) throws Exception {
        return ldao.getLoaiByMa(maloai);
    }
    
    // Thêm loại mới
    public int themLoai(String maloai, String tenloai) throws Exception {
        return ldao.themLoai(maloai, tenloai);
    }
    
    // Sửa loại
    public int suaLoai(String maloai, String tenloai) throws Exception {
        return ldao.suaLoai(maloai, tenloai);
    }
    
    // Xóa loại
    public int xoaLoai(String maloai) throws Exception {
        return ldao.xoaLoai(maloai);
    }
    
    // Kiểm tra mã loại đã tồn tại chưa
    public boolean kiemTraMaLoaiTonTai(String maloai) throws Exception {
        return ldao.kiemTraMaLoaiTonTai(maloai);
    }
    
    // Đếm số sách theo loại
    public int demSoSachTheoLoai(String maloai) throws Exception {
        return ldao.demSoSachTheoLoai(maloai);
    }
}