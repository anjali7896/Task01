<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String role = (String) session.getAttribute("role");
    if(userId == null || !"user".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    int planId = Integer.parseInt(request.getParameter("planId"));
    boolean subscribed = false;
    String title="", description="", trainerName="";
    double price=0;
    int duration=0;

    try(Connection con = DBConnection.getConnection()) {
        PreparedStatement psSub = con.prepareStatement(
            "SELECT * FROM subscriptions WHERE user_id=? AND plan_id=?"
        );
        psSub.setInt(1, userId);
        psSub.setInt(2, planId);
        ResultSet rsSub = psSub.executeQuery();
        subscribed = rsSub.next();

        PreparedStatement psPlan = con.prepareStatement(
            "SELECT fp.title, fp.description, fp.price, fp.duration_days, u.name as trainer_name " +
            "FROM fitness_plans fp JOIN users u ON fp.trainer_id=u.id WHERE fp.id=?"
        );
        psPlan.setInt(1, planId);
        ResultSet rsPlan = psPlan.executeQuery();
        if(rsPlan.next()) {
            title = rsPlan.getString("title");
            description = rsPlan.getString("description");
            price = rsPlan.getDouble("price");
            duration = rsPlan.getInt("duration_days");
            trainerName = rsPlan.getString("trainer_name");
        } else {
            response.sendRedirect("viewPlans.jsp");
            return;
        }
    } catch(Exception e){ e.printStackTrace(); }
%>
<!DOCTYPE html>
<html>
<head>
<title>Plan Details</title>
<style>
body { font-family: Arial; background:#f0f4f7; }
.container { width:60%; margin:40px auto; background:#fff; padding:20px; border-radius:8px; }
h2 { text-align:center; margin-bottom:20px; }
</style>
</head>
<body>
<div class="container">
<h2><%= title %></h2>
<p><strong>Trainer:</strong> <%= trainerName %></p>
<p><strong>Price:</strong> $<%= price %></p>
<% if(subscribed) { %>
    <p><strong>Duration:</strong> <%= duration %> Days</p>
    <p><strong>Description:</strong> <%= description %></p>
<% } else { %>
    <p><em>You need to subscribe to see full plan details.</em></p>
<% } %>
<a href="viewPlans.jsp">Back</a>
</div>
</body>
</html>
