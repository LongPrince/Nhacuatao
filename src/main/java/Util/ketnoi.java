package Util;

import java.sql.Connection;
import java.sql.DriverManager;

public class ketnoi {
	// không sài biến static cho kết nối vì ...
	public static Connection getConnection() throws Exception {
		Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
		return DriverManager.getConnection(
				"jdbc:sqlserver://localhost:1433;databaseName=Nhacuatao; user=sa; password=123;trustServerCertificate=true;");
	}

	public static void main(String[] args) throws Exception {
		Connection cn = ketnoi.getConnection();
		if (cn != null)
			System.out.println("Ket noi thanh cong");
		else
			System.out.println("Co loi");
	}
}
