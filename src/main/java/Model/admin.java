package Model;

public class admin {
    private long maadmin;
    private String hoten;
    private String diachi;
    private String sodt;
    private String email;
    private String username;
    private String pass;
    
    public admin() {
    }
    
    public admin(long maadmin, String hoten, String diachi, String sodt, String email, String username, String pass) {
        this.maadmin = maadmin;
        this.hoten = hoten;
        this.diachi = diachi;
        this.sodt = sodt;
        this.email = email;
        this.username = username;
        this.pass = pass;
    }

    public long getMaadmin() {
        return maadmin;
    }

    public void setMaadmin(long maadmin) {
        this.maadmin = maadmin;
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

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }
}