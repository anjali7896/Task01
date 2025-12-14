<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if(userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<title>My Followed Trainers</title>
<style>
body { font-family: Arial; background:#f0f4f7; }
.container { width:80%; margin:40px auto; background:#fff; padding:20px; border-radius:8px; }
table { width:100%; border-collapse: collapse; }
th, td { padding:10px; border:1px solid #ccc; text-align:center; }
th { background:#007bff; color:white; }
</style>
</head>
<body>
<div class="container">
<h2>Trainers I Follow</h2>
<table>
<tr>
    <th>Name</th>
    <th>Email</th>
</tr>
<%
    try(Connection con = DBConnection.getConnection()) {
        PreparedStatement ps = con.prepareStatement(
            "SELECT u.name, u.email FROM users u JOIN user_follows uf ON u.id = uf.trainer_id WHERE uf.user_id=?"
        );
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        while(rs.next()) {
%>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
</tr>
<%
        }
    } catch(Exception e) { e.printStackTrace(); }
%>
</table>
</div>
</body>
</html>
