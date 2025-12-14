<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>
<%
    String role = (String)session.getAttribute("role");
    Integer userId = (Integer)session.getAttribute("userId");

    if(role == null || !role.equals("trainer")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Trainer Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f4f7; }
        .container { width: 90%; margin: 50px auto; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { text-align: center; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        table, th, td { border: 1px solid #ccc; }
        th, td { padding: 10px; text-align: center; }
        a { text-decoration: none; color: #007bff; }
        a:hover { text-decoration: underline; }
        .create-btn { display:inline-block; margin-bottom:15px; padding:8px 15px; background:#28a745; color:white; border-radius:5px; text-decoration:none; }
        .create-btn:hover { background:#218838; }
    </style>
</head>
<body>
    <div class="container">
        <h2>My Fitness Plans</h2>
        <a class="create-btn" href="createPlan.jsp">+ Create New Plan</a>
        <table>
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th>Price</th>
                <th>Duration</th>
                <th>Actions</th>
            </tr>
            <%
                try(Connection con = DBConnection.getConnection()) {
                    PreparedStatement ps = con.prepareStatement(
                        "SELECT * FROM fitness_plans WHERE trainer_id=?"
                    );
                    ps.setInt(1, userId);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("description") %></td>
                <td><%= rs.getDouble("price") %></td>
                <td><%= rs.getInt("duration_days") %></td>
                <td>
                    <a href="editPlan.jsp?id=<%= rs.getInt("id") %>">Edit</a> |
                    <a href="DeletePlanServlet?id=<%= rs.getInt("id") %>" onclick="return confirm('Are you sure?')">Delete</a>
                </td>
            </tr>
            <%      }
                } catch(Exception e) { out.println("Error: "+e.getMessage()); }
            %>
        </table>
    </div>
</body>
</html>
