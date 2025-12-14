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
    String title="", description="";
    double price=0;
    int duration=0;

    try(Connection con = DBConnection.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM fitness_plans WHERE id=?");
        ps.setInt(1, planId);
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            title = rs.getString("title");
            description = rs.getString("description");
            price = rs.getDouble("price");
            duration = rs.getInt("duration_days");
        } else {
            response.sendRedirect("viewPlans.jsp");
        }
    } catch(Exception e){ e.printStackTrace(); }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Gateway</title>
    <style>
        body { font-family: Arial; background: #f0f4f7; }
        .container { width: 400px; margin: 50px auto; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); text-align: center; }
        button { padding: 12px 25px; background: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        button:hover { background: #218838; }
        h2 { margin-bottom: 20px; }
        p { margin: 10px 0; }
    </style>
    <script>
        function simulatePayment(e) {
            e.preventDefault(); // prevent form default submission

            // You can add animation or delay for "processing payment"
            alert("Payment successful! Redirecting to My Subscriptions...");

            // After "payment", redirect to mySubscriptions.jsp
            window.location.href = "mySubscriptions.jsp";
        }
    </script>
</head>
<body>
<div class="container">
    <h2>Payment Gateway</h2>
    <p><strong>Plan:</strong> <%=title%></p>
    <p><strong>Price:</strong> $<%=price%></p>
    <p><strong>Duration:</strong> <%=duration%> days</p>

    <form id="paymentForm" onsubmit="simulatePayment(event)">
        <input type="hidden" name="planId" value="<%=planId%>">
        <button type="submit">Pay & Subscribe</button>
    </form>
    <a href="viewPlans.jsp">Cancel</a>
</div>
</body>
</html>
