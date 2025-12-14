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
<title>Available Plans</title>
<style>
body { font-family:Arial; background:#f0f4f7; }
.container { width:90%; margin:40px auto; background:#fff; padding:25px; border-radius:8px; }
table { width:100%; border-collapse:collapse; }
th, td { padding:10px; border:1px solid #ccc; text-align:center; }
th { background:#007bff; color:white; }
.btn { background:#28a745; color:white; padding:6px 12px; border-radius:5px; text-decoration:none; cursor:pointer; }
.btn:hover { background:#218838; }
</style>
</head>
<body>
<div class="container">
<h2>Available Fitness Plans</h2>
<table>
<tr>
<th>Title</th><th>Trainer</th><th>Price</th><th>Subscribe</th><th>Follow Trainer</th>
</tr>
<%
try(Connection con = DBConnection.getConnection()) {
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery(
        "SELECT f.id,f.title,f.price,u.name AS trainer,u.id AS trainerId " +
        "FROM fitness_plans f JOIN users u ON f.trainer_id=u.id"
    );
    while(rs.next()) {
        int planId = rs.getInt("id");
        int trainerId = rs.getInt("trainerId");

        // Check if user already follows this trainer
        PreparedStatement checkFollow = con.prepareStatement(
            "SELECT * FROM follows WHERE user_id=? AND trainer_id=?"
        );
        checkFollow.setInt(1, userId);
        checkFollow.setInt(2, trainerId);
        ResultSet followRS = checkFollow.executeQuery();
        boolean isFollowing = followRS.next();
%>
<tr>
<td><%= rs.getString("title") %></td>
<td><%= rs.getString("trainer") %></td>
<td>₹ <%= rs.getDouble("price") %></td>
<td>
<form action="SubscribeServlet" method="post">
<input type="hidden" name="planId" value="<%=planId%>">
<button type="submit" class="btn">Subscribe</button>
</form>
</td>
<td>
<form action="FollowServlet" method="post">
<input type="hidden" name="trainerId" value="<%=trainerId%>">
<button type="submit" class="btn">
<%= isFollowing ? "Unfollow" : "Follow" %>
</button>
</form>
</td>
</tr>
<% } } catch(Exception e){ e.printStackTrace(); } %>
</table>
<a href="myAccount.jsp">Go to Dashboard</a>
</div>
</body>
</html>
