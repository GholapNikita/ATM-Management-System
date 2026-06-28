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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        int accNo = Integer.parseInt(request.getParameter("acc_no"));
        int pin = Integer.parseInt(request.getParameter("pin"));
        double balance = 0; // New account ka default balance

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(acc_no, name, pin, balance) VALUES(?, ?, ?, ?)"
            );
            ps.setInt(1, accNo);
            ps.setString(2, name);
            ps.setInt(3, pin);
            ps.setDouble(4, balance);

            int result = ps.executeUpdate();
            con.close();

            if(result > 0){
                // Success → redirect login
                response.sendRedirect("login.jsp?msg=registered");
            } else {
                response.sendRedirect("register.jsp?error=1");
            }
        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=2"); // DB error
        }
    }
}