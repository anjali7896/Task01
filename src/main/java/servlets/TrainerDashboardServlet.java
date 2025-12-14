package servlets;

import db.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

public class TrainerDashboardServlet extends HttpServlet {

    public static class Plan {
        public int id;
        public String title;
        public String description;
        public double price;
        public int duration;
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || !"trainer".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int trainerId = (int) session.getAttribute("userId");
        List<Plan> plans = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM fitness_plans WHERE trainer_id=?"
            );
            ps.setInt(1, trainerId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Plan p = new Plan();
                p.id = rs.getInt("id");
                p.title = rs.getString("title");
                p.description = rs.getString("description");
                p.price = rs.getDouble("price");
                p.duration = rs.getInt("duration_days");
                plans.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("plans", plans);
        req.getRequestDispatcher("dashboard.jsp").forward(req, resp);
    }
}
