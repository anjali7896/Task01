package servlets;

import db.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class DeletePlanServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer trainerId = (Integer)session.getAttribute("userId");
        String role = (String)session.getAttribute("role");

        if(trainerId == null || !role.equals("trainer")) {
            resp.sendRedirect("../login.jsp");
            return;
        }

        int planId = Integer.parseInt(req.getParameter("id"));

        try(Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM fitness_plans WHERE id=? AND trainer_id=?"
            );
            ps.setInt(1, planId);
            ps.setInt(2, trainerId);

            ps.executeUpdate();
            resp.sendRedirect("dashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            resp.getWriter().print("Error deleting plan");
        }
    }
}
