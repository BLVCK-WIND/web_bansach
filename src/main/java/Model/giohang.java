package Model;

public class giohang {
    private String masach;
    private String tensach;
    private long soluong;
    private long gia;
    private String anh;
    private boolean isChecked; // để đánh dấu checkbox có được chọn không

    // Constructor
    public giohang(String masach, String tensach, long soluong, long gia, String anh) {
        this.masach = masach;
        this.tensach = tensach;
        this.soluong = soluong;
        this.gia = gia;
        this.anh = anh;
        this.isChecked = true; // mặc định khi thêm vào giỏ là được chọn
    }

    // ========================
    // Getter methods
    // ========================
    public String getMasach() {
        return masach;
    }

    public String getTensach() {
        return tensach;
    }

    public long getSoluong() {
        return soluong;
    }

    public long getGia() {
        return gia;
    }

    public String getAnh() {
        return anh;
    }

    public long getThanhtien() {
        return soluong * gia;
    }

    public boolean isChecked() {
        return isChecked;
    }

    // ========================
    // Setter methods
    // ========================
    public void setSoluong(long soluong) {
        this.soluong = soluong;
    }

    public void setChecked(boolean checked) {
        this.isChecked = checked;
    }
}
