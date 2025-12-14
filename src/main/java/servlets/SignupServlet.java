package servlets;

import db.DBConnection;
import Utils.PasswordUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class SignupServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String role = req.getParameter("role"); // user or trainer

        try (Connection con = DBConnection.getConnection()) {

            // Check if user already exists
            PreparedStatement check = con.prepareStatement(
                "SELECT id FROM users WHERE email=?"
            );
            check.setString(1, email);
            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                resp.getWriter().print("User already exists");
                return;
            }

            // ✅ Generate salt and hash password (String-based)
            String salt = PasswordUtil.generateSalt();
            String hashedPassword = PasswordUtil.hashPassword(password, salt);

            // Insert new user into database
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(name,email,password_hash,salt,role) VALUES (?,?,?,?,?)"
            );
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, hashedPassword);
            ps.setString(4, salt);
            ps.setString(5, role);

            ps.executeUpdate();

            // Redirect to login page
            resp.sendRedirect("login.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().print("Signup Error");
        }
    }
}
