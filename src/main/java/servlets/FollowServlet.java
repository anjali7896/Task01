package servlets;

import db.DBConnection;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class FollowServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if(session == null || !"user".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int trainerId = Integer.parseInt(req.getParameter("trainerId"));

        try(Connection con = DBConnection.getConnection()) {
            // Check if already following
            PreparedStatement check = con.prepareStatement(
                "SELECT * FROM user_follows WHERE user_id=? AND trainer_id=?"
            );
            check.setInt(1, userId);
            check.setInt(2, trainerId);
            ResultSet rs = check.executeQuery();

            if(rs.next()) {
                // Already following → unfollow
                PreparedStatement del = con.prepareStatement(
                    "DELETE FROM user_follows WHERE user_id=? AND trainer_id=?"
                );
                del.setInt(1, userId);
                del.setInt(2, trainerId);
                del.executeUpdate();
            } else {
                // Follow
                PreparedStatement insert = con.prepareStatement(
                    "INSERT INTO user_follows(user_id, trainer_id) VALUES (?,?)"
                );
                insert.setInt(1, userId);
                insert.setInt(2, trainerId);
                insert.executeUpdate();
            }

        } catch(Exception e){ e.printStackTrace(); }

        resp.sendRedirect("viewPlans.jsp");
    }
}
