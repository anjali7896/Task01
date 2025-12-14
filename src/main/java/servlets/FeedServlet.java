package servlets;

import db.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FeedServlet extends HttpServlet {

    public static class FeedItem {
        public int planId;
        public String planTitle;
        public String planDesc;
        public double price;
        public int duration;
        public int trainerId;
        public String trainerName;
        public boolean subscribed;
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if(session == null || !"user".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        List<FeedItem> feed = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT fp.id AS plan_id, fp.title, fp.description, fp.price, fp.duration_days, " +
                    "u.id AS trainer_id, u.name AS trainer_name, " +
                    "CASE WHEN us.id IS NOT NULL THEN 1 ELSE 0 END AS subscribed " +
                    "FROM fitness_plans fp " +
                    "JOIN users u ON fp.trainer_id = u.id " +
                    "LEFT JOIN user_subscriptions us ON fp.id = us.plan_id AND us.user_id=? " +
                    "WHERE fp.trainer_id IN (SELECT trainer_id FROM user_follows WHERE user_id=?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, userId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                FeedItem item = new FeedItem();
                item.planId = rs.getInt("plan_id");
                item.planTitle = rs.getString("title");
                item.planDesc = rs.getString("description");
                item.price = rs.getDouble("price");
                item.duration = rs.getInt("duration_days");
                item.trainerId = rs.getInt("trainer_id");
                item.trainerName = rs.getString("trainer_name");
                item.subscribed = rs.getInt("subscribed") == 1;
                feed.add(item);
            }

            req.setAttribute("feed", feed);
            req.getRequestDispatcher("feed.jsp").forward(req, resp);

        } catch(Exception e) {
            e.printStackTrace();
            resp.getWriter().print("Error loading feed.");
        }
    }
}
