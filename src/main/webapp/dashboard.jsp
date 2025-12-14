<%@ page import="java.util.List" %>
<%@ page import="servlets.TrainerDashboardServlet.Plan" %>
<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("trainer")) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Plan> plans = (List<Plan>) request.getAttribute("plans");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Trainer Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f4f7; }
        .container {
            width: 90%;
            margin: 50px auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 { text-align: center; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        table, th, td { border: 1px solid #ccc; }
        th, td { padding: 10px; text-align: center; }
        a { text-decoration: none; color: #007bff; }
        a:hover { text-decoration: underline; }
        .create-btn {
            display: inline-block;
            margin-bottom: 15px;
            padding: 8px 15px;
            background: #28a745;
            color: white;
            border-radius: 5px;
            text-decoration: none;
        }
        .create-btn:hover { background: #218838; }
    </style>
</head>

<body>
<div class="container">
    <h2>My Fitness Plans</h2>

    <a class="create-btn" href="<%= request.getContextPath() %>/createPlan.jsp">
        + Create New Plan
    </a>

    <table>
        <tr>
            <th>Title</th>
            <th>Description</th>
            <th>Price</th>
            <th>Duration</th>
            <th>Actions</th>
        </tr>

        <%
            if (plans != null && !plans.isEmpty()) {
                for (Plan p : plans) {
        %>
        <tr>
            <td><%= p.title %></td>
            <td><%= p.description %></td>
            <td><%= p.price %></td>
            <td><%= p.duration %> days</td>
            <td>
                <a href="editplan.jsp?id=<%= p.id %>">Edit</a>
     
                <a href="<%= request.getContextPath() %>/DeletePlanServlet?id=<%= p.id %>"
                   onclick="return confirm('Are you sure?')">Delete</a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5">No plans created yet.</td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>
