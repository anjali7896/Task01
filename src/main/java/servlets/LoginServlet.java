package servlets;

import db.DBConnection;
import Utils.PasswordUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "SELECT id, password_hash, salt, role FROM users WHERE email=?"
            );
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                resp.sendRedirect("login.jsp?error=invalid");
                return;
            }

            int userId = rs.getInt("id");
            String storedHash = rs.getString("password_hash");
            String salt = rs.getString("salt");
            String role = rs.getString("role");

            // ✅ CORRECT METHOD CALL (3 params)
            boolean isValid = PasswordUtil.verifyPassword(
                    password, salt, storedHash
            );

            if (!isValid) {
                resp.sendRedirect("login.jsp?error=invalid");
                return;
            }

            HttpSession session = req.getSession();
            session.setAttribute("userId", userId);
            session.setAttribute("role", role);

            // Role-based redirect
            if ("trainer".equals(role)) {
                resp.sendRedirect(req.getContextPath() + "/dashboard");
            } else {
                resp.sendRedirect(req.getContextPath() + "/viewPlans.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().print("Login Error");
        }
    }
}
