package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

	private static final String URL = "jdbc:sqlserver://192.168.1.72:1433;databaseName=Banco;user=sa;password=1234;encrypt=true;trustServerCertificate=true";
	
	public static Connection getConnection() throws Exception {
		
			Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
			return DriverManager.getConnection(URL);
	}
	
	
}
