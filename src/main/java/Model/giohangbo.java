package Model;

import java.util.ArrayList;
import java.util.Iterator;

public class giohangbo {
    private ArrayList<giohang> ds = new ArrayList<>();

    // =========================
    // Các hàm xử lý cơ bản
    // =========================

    public ArrayList<giohang> getds() {
        return ds;
    }

    public void them(String masach, String tensach, long gia, String anh) {
        for (giohang gh : ds) {
            if (gh.getMasach().equals(masach)) {
                gh.setSoluong(gh.getSoluong() + 1);
                return;
            }
        }
        giohang gh = new giohang(masach, tensach, 1, gia, anh);
        ds.add(gh);
    }

    public void xoa(String masach) {
        for (int i = 0; i < ds.size(); i++) {
            if (ds.get(i).getMasach().equals(masach)) {
                ds.remove(i);
                return;
            }
        }
    }

    public void xoaAll() {
        ds.clear();
    }

    public void capnhat(String masach, long soluongmoi) {
        for (giohang gh : ds) {
            if (gh.getMasach().equals(masach)) {
                gh.setSoluong(soluongmoi);
                return;
            }
        }
    }

    public long tongTien() {
        long tong = 0;
        for (giohang gh : ds) {
            tong += gh.getThanhtien();
        }
        return tong;
    }

    // =========================
    // Các hàm hỗ trợ checkbox
    // =========================

    public void toggleCheck(String masach, boolean checked) {
        for (giohang gh : ds) {
            if (gh.getMasach().equals(masach)) {
                gh.setChecked(checked);
                return;
            }
        }
    }

    public void xoaSachDaChon() {
        Iterator<giohang> iterator = ds.iterator();
        while (iterator.hasNext()) {
            giohang gh = iterator.next();
            if (gh.isChecked()) {
                iterator.remove();
            }
        }
    }

    public long tongTienChecked() {
        long tong = 0;
        for (giohang gh : ds) {
            if (gh.isChecked()) {
                tong += gh.getThanhtien();
            }
        }
        return tong;
    }

    public boolean hasCheckedItems() {
        for (giohang gh : ds) {
            if (gh.isChecked()) return true;
        }
        return false;
    }
    
    // =========================
    // ✅ THÊM HÀM MỚI: Lấy số lượng của 1 sách trong giỏ
    // =========================
    
    /**
     * Lấy số lượng của một sách trong giỏ hàng
     * @param masach - Mã sách cần kiểm tra
     * @return Số lượng hiện có (0 nếu chưa có)
     */
    public long getSoLuongTrongGio(String masach) {
        for (giohang gh : ds) {
            if (gh.getMasach().equals(masach)) {
                return gh.getSoluong();
            }
        }
        return 0; // Chưa có trong giỏ
    }
}