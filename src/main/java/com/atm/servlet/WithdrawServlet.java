package com.atm.servlet;

import com.atm.connection.DBConnection;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/withdraw")
public class WithdrawServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if(session.getAttribute("acc_no") == null){
            response.sendRedirect("login.jsp");
            return;
        }

        int accNo = (int) session.getAttribute("acc_no");
        double amount = Double.parseDouble(request.getParameter("amount"));
        String accType = request.getParameter("acc_type");

        try {
            Connection con = DBConnection.getConnection();

            // 🔍 Check balance
            PreparedStatement check = con.prepareStatement(
                "SELECT balance FROM users WHERE acc_no=?"
            );
            check.setInt(1, accNo);
            ResultSet rs = check.executeQuery();

            if(rs.next()){
                double balance = rs.getDouble("balance");

                if(balance < amount){
                    response.sendRedirect("withdraw.jsp?error=lowbalance");
                    return;
                }
            }

            // 🔽 Update balance
            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET balance = balance - ? WHERE acc_no=?"
            );
            ps.setDouble(1, amount);
            ps.setInt(2, accNo);
            ps.executeUpdate();

            // 🧾 Insert transaction
            PreparedStatement tx = con.prepareStatement(
                "INSERT INTO transactions (acc_no, type, amount, acc_type) VALUES (?, ?, ?, ?)"
            );
            tx.setInt(1, accNo);
            tx.setString(2, "Withdraw");
            tx.setDouble(3, amount);
            tx.setString(4, accType);
            tx.executeUpdate();

            con.close();

            // 🖨 Save for print
            session.setAttribute("last_amount", amount);
            session.setAttribute("last_type", "Withdraw");
            session.setAttribute("last_acc_type", accType);

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("printOption.jsp");
    }
}