<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");
    Integer userId = (Integer) session.getAttribute("userId");

    if (role == null || !role.equals("user")) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>My Subscriptions</title>
<style>
body { font-family: Arial; background:#f0f4f7; }
.container { width:90%; margin:40px auto; background:#fff; padding:20px; border-radius:8px; }
table { width:100%; border-collapse: collapse; }
th, td { padding:10px; border:1px solid #ccc; text-align:center; }
th { background:#28a745; color:white; }
</style>
</head>

<body>
<div class="container">
<h2>My Subscribed Plans</h2>

<table>
<tr>
    <th>Title</th>
    <th>Description</th>
    <th>Duration</th>
    <th>Subscribed On</th>
</tr>

<%
    try (Connection con = DBConnection.getConnection()) {

        PreparedStatement ps = con.prepareStatement(
            "SELECT p.title, p.description, p.duration_days, s.subscribed_on " +
            "FROM subscriptions s JOIN fitness_plans p ON s.plan_id = p.id " +
            "WHERE s.user_id = ?"
        );

        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("description") %></td>
    <td><%= rs.getInt("duration_days") %> Days</td>
    <td><%= rs.getTimestamp("subscribed_on") %></td>
</tr>
<%
        }
    } catch(Exception e) { e.printStackTrace(); }
%>

</table>
</div>
</body>
</html>
