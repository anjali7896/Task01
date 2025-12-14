<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String role = (String) session.getAttribute("role");
    if(userId == null || !"user".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<title>Follow Trainers</title>
<style>
body { font-family: Arial; background:#f0f4f7; }
.container { width:80%; margin:40px auto; background:#fff; padding:20px; border-radius:8px; }
table { width:100%; border-collapse: collapse; }
th, td { padding:10px; border:1px solid #ccc; text-align:center; }
th { background:#007bff; color:white; }
button { background:#28a745; color:white; border:none; padding:6px 12px; cursor:pointer; border-radius:4px; }
button.unfollow { background:#dc3545; }
button:hover { opacity:0.8; }
</style>
</head>
<body>
<div class="container">
<h2>Trainers</h2>
<table>
<tr>
    <th>Name</th>
    <th>Email</th>
    <th>Action</th>
</tr>
<%
    try(Connection con = DBConnection.getConnection()) {
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT id, name, email FROM users WHERE role='trainer'");

        while(rs.next()) {
            int trainerId = rs.getInt("id");
            String name = rs.getString("name");
            String email = rs.getString("email");

            // Check if user already follows this trainer
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM user_follows WHERE user_id=? AND trainer_id=?"
            );
            ps.setInt(1, userId);
            ps.setInt(2, trainerId);
            ResultSet rsFollow = ps.executeQuery();
            boolean isFollowing = rsFollow.next();
%>
<tr>
    <td><%= name %></td>
    <td><%= email %></td>
    <td>
        <form action="FollowTrainerServlet" method="post" style="display:inline;">
            <input type="hidden" name="trainerId" value="<%= trainerId %>">
            <input type="hidden" name="action" value="<%= isFollowing ? "unfollow" : "follow" %>">
            <button type="submit" class="<%= isFollowing ? "unfollow" : "" %>">
                <%= isFollowing ? "Unfollow" : "Follow" %>
            </button>
        </form>
    </td>
</tr>
<%
        }
    } catch(Exception e) { e.printStackTrace(); }
%>
</table>
</div>
</body>
</html>
