

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;


import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnect {
    static Connection con;

    public static Connection getConnect() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/flight","root", ""
            );
        } catch (Exception e) {
            System.out.println(e);
        }
        return con;
    }
}
