package Model;

import java.util.ArrayList;

public class sachbo {
    sachdao sdao = new sachdao();
    ArrayList<sach> ds;
    
    // Lấy tất cả sách
    public ArrayList<sach> getSach() throws Exception {
        ds = sdao.getSach();
        return ds;
    }
    
    // Lấy sách mới
    public ArrayList<sach> getSachMoi() throws Exception {
        return sdao.getSachMoi();
    }
    
    // Lấy sách theo mã
    public sach getSachByMa(String masach) throws Exception {
        return sdao.getSachByMa(masach);
    }
    
    // Tìm kiếm sách
    public ArrayList<sach> timKiemSach(String keyword, String maloai) throws Exception {
        return sdao.timKiemSach(keyword, maloai);
    }
    
    // Tìm theo danh mục - CẬP NHẬT ĐỂ XỬ LÝ DANH MỤC "SÁCH MỚI"
    public ArrayList<sach> timTheodanhmuc(String maLoai) throws Exception {
        // Nếu là danh mục "Sách Mới", trả về danh sách sách mới
        if ("MOI".equalsIgnoreCase(maLoai.trim())) {
            return getSachMoi();
        }
        
        // Nếu không, tìm theo loại bình thường
        if (ds == null) {
            ds = getSach();
        }
        ArrayList<sach> tam = new ArrayList<sach>();
        for (sach s : ds) {
            if (s.getMaLoai().trim().toLowerCase().equals(maLoai.trim().toLowerCase()))
                tam.add(s);
        }
        return tam;
    }
    
//    // Tìm theo danh mục (giữ lại cho tương thích)
//    public ArrayList<sach> timTheodanhmuc(String maLoai) throws Exception {
//        if (ds == null) {
//            ds = getSach();
//        }
//        ArrayList<sach> tam = new ArrayList<sach>();
//        for (sach s : ds) {
//            if (s.getMaLoai().trim().toLowerCase().equals(maLoai.trim().toLowerCase()))
//                tam.add(s);
//        }
//        return tam;
//    }
    
    // Tìm sách (giữ lại cho tương thích)
    public ArrayList<sach> timSach(String key) throws Exception {
        if (ds == null) {
            ds = getSach();
        }
        ArrayList<sach> tam = new ArrayList<sach>();
        for (sach s : ds) {
            if (s.getTenSach().trim().toLowerCase().contains(key.trim().toLowerCase()) ||
                s.getTacGia().trim().toLowerCase().contains(key.trim().toLowerCase()) ||
                s.getMaLoai().trim().toLowerCase().contains(key.trim().toLowerCase())) {
                tam.add(s);
            }
        }
        return tam;
    }
    
    // Thêm sách mới
    public int themSach(sach s) throws Exception {
        return sdao.themSach(s);
    }
    
    // Sửa sách
    public int suaSach(sach s) throws Exception {
        return sdao.suaSach(s);
    }
    
    // Xóa sách
    public int xoaSach(String masach) throws Exception {
        return sdao.xoaSach(masach);
    }
    
    // Kiểm tra mã sách đã tồn tại chưa
    public boolean kiemTraMaSachTonTai(String masach) throws Exception {
        return sdao.kiemTraMaSachTonTai(masach);
    }
}