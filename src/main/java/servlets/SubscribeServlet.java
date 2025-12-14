package servlets;

import db.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class SubscribeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || !"user".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int planId = Integer.parseInt(req.getParameter("planId"));

        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO subscriptions(user_id, plan_id) VALUES (?, ?)"
            );
            ps.setInt(1, userId);
            ps.setInt(2, planId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // fake payment success
        resp.sendRedirect("mySubscriptions.jsp");
    }
}
