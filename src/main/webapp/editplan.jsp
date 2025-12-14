<%@ page import="java.sql.*, db.DBConnection" %>
<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");
    Integer trainerId = (Integer) session.getAttribute("userId");

    if (role == null || !role.equals("trainer")) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    int planId = Integer.parseInt(request.getParameter("id"));

    String title = "", description = "";
    double price = 0;
    int duration = 0;

    try (Connection con = DBConnection.getConnection()) {

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM fitness_plans WHERE id=? AND trainer_id=?"
        );
        ps.setInt(1, planId);
        ps.setInt(2, trainerId);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            title = rs.getString("title");
            description = rs.getString("description");
            price = rs.getDouble("price");
            duration = rs.getInt("duration_days");
        } else {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Fitness Plan</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f4f7;
        }
        .container {
            width: 400px;
            margin: 50px auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        input, textarea, button {
            width: 100%;
            padding: 10px;
            margin-top: 12px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        textarea {
            resize: vertical;
        }
        button {
            background: #ffc107;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background: #e0a800;
        }
        a {
            display: block;
            margin-top: 15px;
            text-align: center;
            color: #007bff;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
<div class="container">
    <h2>Edit Fitness Plan</h2>

    <form method="post" action="<%= request.getContextPath() %>/EditPlanServlet">
        <input type="hidden" name="id" value="<%= planId %>">

        <input type="text" name="title" value="<%= title %>" required>

        <textarea name="description" required><%= description %></textarea>

        <input type="number" step="0.01" name="price" value="<%= price %>" required>

        <input type="number" name="duration" value="<%= duration %>" required>

        <button type="submit">Update Plan</button>
    </form>

    <a href="<%= request.getContextPath() %>/dashboard">Back to Dashboard</a>
</div>
</body>
</html>
