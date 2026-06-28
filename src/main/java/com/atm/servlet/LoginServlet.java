package com.atm.servlet;

import com.atm.connection.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("Form submitted");
        System.out.println("Acc no: " + request.getParameter("acc_no"));
        System.out.println("Pin: " + request.getParameter("pin"));

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM users WHERE acc_no=? AND pin=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(request.getParameter("acc_no")));
            ps.setInt(2, Integer.parseInt(request.getParameter("pin")));

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("acc_no", rs.getInt("acc_no"));
                session.setAttribute("name", rs.getString("name"));
                response.sendRedirect("dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=1");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}