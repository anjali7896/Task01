package servlets;

import db.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class EditPlanServlet extends HttpServlet {

	

	    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        resp.sendRedirect("editPlan.jsp?id=" + req.getParameter("id"));
	    }

	    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        HttpSession session = req.getSession(false);
	        if (session == null || !"trainer".equals(session.getAttribute("role"))) {
	            resp.sendRedirect("login.jsp");
	            return;
	        }

	        int trainerId = (int) session.getAttribute("userId");

	        int id = Integer.parseInt(req.getParameter("id"));
	        String title = req.getParameter("title");
	        String description = req.getParameter("description");
	        double price = Double.parseDouble(req.getParameter("price"));
	        int duration = Integer.parseInt(req.getParameter("duration"));

	        try (Connection con = DBConnection.getConnection()) {
	            PreparedStatement ps = con.prepareStatement(
	                "UPDATE fitness_plans SET title=?, description=?, price=?, duration_days=? WHERE id=? AND trainer_id=?"
	            );
	            ps.setString(1, title);
	            ps.setString(2, description);
	            ps.setDouble(3, price);
	            ps.setInt(4, duration);
	            ps.setInt(5, id);
	            ps.setInt(6, trainerId);
	            ps.executeUpdate();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        resp.sendRedirect("dashboard");
	    }
	}
