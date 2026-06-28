package com.atm.servlet;

import com.atm.connection.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/deposit")
public class DepositServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // 🔒 Session check
        if (session.getAttribute("acc_no") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int accNo = (int) session.getAttribute("acc_no");
        String accType = request.getParameter("acc_type");
        double amount = 0;

        try {
            amount = Double.parseDouble(request.getParameter("amount"));
        } catch (Exception e) {
            response.sendRedirect("deposit.jsp?error=invalid");
            return;
        }

        // ❌ Validation
        if (amount <= 0 || accType == null || accType.equals("")) {
            response.sendRedirect("deposit.jsp?error=invalid");
            return;
        }

        try {
            Connection con = DBConnection.getConnection();

            // 1️⃣ Update balance
            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET balance = balance + ? WHERE acc_no=?"
            );
            ps.setDouble(1, amount);
            ps.setInt(2, accNo);
            ps.executeUpdate();

            // 2️⃣ Insert transaction with account type
            PreparedStatement tx = con.prepareStatement(
                "INSERT INTO transactions (acc_no, type, amount, acc_type) VALUES (?, ?, ?, ?)"
            );
            tx.setInt(1, accNo);
            tx.setString(2, "Deposit");
            tx.setDouble(3, amount);
            tx.setString(4, accType);
            tx.executeUpdate();

            con.close();

            // 3️⃣ Save last transaction (for print page)
            session.setAttribute("last_amount", amount);
            session.setAttribute("last_type", "Deposit");
            session.setAttribute("last_acc_type", accType);

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 4️⃣ Redirect to print option page
        response.sendRedirect("printOption.jsp");
    }
}