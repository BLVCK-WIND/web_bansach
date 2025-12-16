package Model;

import java.sql.Connection;
import java.sql.DriverManager;

public class ketnoi {
    public Connection cn;

    public void ketnoi() throws Exception {
        // Nạp driver JDBC
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

        // Kết nối tới SQL Server
        cn = DriverManager.getConnection(
        	    "jdbc:sqlserver://localhost\\SQLEXPRESS:1433;"
        	  + "databaseName=Qlsach;"
        	  + "user=sa;"
        	  + "password=123;"
        	  + "encrypt=true;"
        	  + "trustServerCertificate=true;"
        	);


        System.out.println("✅ Kết nối SQL Server thành công!");
    }

    public static void main(String[] args) {
        ketnoi kn = new ketnoi();
        try {
            kn.ketnoi();
        } catch (Exception e) {
            System.out.println("❌ Lỗi kết nối: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
