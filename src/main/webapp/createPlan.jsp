<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("trainer")) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Create Fitness Plan</title>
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
        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
        }
        input, textarea, button {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        textarea {
            resize: vertical;
            min-height: 80px;
        }
        button {
            margin-top: 18px;
            background: #28a745;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background: #218838;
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

    <h2>Create Fitness Plan</h2>

    <form method="post" action="<%= request.getContextPath() %>/CreatePlanServlet">

        <label>Plan Title</label>
        <input type="text" name="title" required>

        <label>Description</label>
        <textarea name="description" required></textarea>

        <label>Price (₹)</label>
        <input type="number" step="0.01" name="price" required>

        <label>Duration (Days)</label>
        <input type="number" name="duration" required>

        <button type="submit">Create Plan</button>

    </form>

    <a href="<%= request.getContextPath() %>/dashboard">Back to Dashboard</a>

</div>
</body>
</html>
