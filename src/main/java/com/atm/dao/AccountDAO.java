package com.atm.dao;
import java.sql.*;
import com.atm.connection.DBConnection;

public class AccountDAO {

    public static double getBalance(int accNo) {
        double bal = 0;
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps =
              con.prepareStatement("select balance from users where acc_no=?");
            ps.setInt(1, accNo);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                bal = rs.getDouble(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return bal;
    }
}