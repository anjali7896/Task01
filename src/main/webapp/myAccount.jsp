<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String role = (String) session.getAttribute("role");
    if(userId==null || !"user".equals(role)) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>
<style>
body { font-family:Arial; background:#f0f4f7; }
.container { width:90%; margin:40px auto; background:#fff; padding:25px; border-radius:8px; }
table { width:100%; border-collapse:collapse; margin-bottom:30px; }
th, td { border:1px solid #ccc; padding:10px; text-align:center; }
th { background:#007bff; color:white; }
</style>
</head>
<body>
<div class="container">
<h2>Subscribed Plans</h2>
<table>
<tr><th>Title</th><th>Trainer</th><th>Price</th><th>Duration</th></tr>
<%
try(Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement(
        "SELECT f.title,f.price,f.duration_days,u.name AS trainer " +
        "FROM subscriptions s " +
        "JOIN fitness_plans f ON s.plan_id=f.id " +
        "JOIN users u ON f.trainer_id=u.id " +
        "WHERE s.user_id=?"
    );
    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();
    while(rs.next()) {
%>
<tr>
<td><%=rs.getString("title")%></td>
<td><%=rs.getString("trainer")%></td>
<td>₹ <%=rs.getDouble("price")%></td>
<td><%=rs.getInt("duration_days")%> Days</td>
</tr>
<% } } catch(Exception e){ e.printStackTrace(); } %>
</table>

<h2>Followed Trainers</h2>
<table>
<tr><th>Trainer Name</th><th>Actions</th></tr>
<%
try(Connection con = DBConnection.getConnection()) {
    PreparedStatement ps = con.prepareStatement(
        "SELECT u.id,u.name FROM follows f JOIN users u ON f.trainer_id=u.id WHERE f.user_id=?"
    );
    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();
    while(rs.next()) {
%>
<tr>
<td><%=rs.getString("name")%></td>
<td>
<form action="FollowServlet" method="post">
<input type="hidden" name="trainerId" value="<%=rs.getInt("id")%>">
<button type="submit">Unfollow</button>
</form>
</td>
</tr>
<% } } catch(Exception e){ e.printStackTrace(); } %>
</table>
</div>
</body>
</html>
