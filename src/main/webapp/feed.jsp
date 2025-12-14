<%@ page import="java.util.List" %>
<%@ page import="servlets.FeedServlet.FeedItem" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equals("user")) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<FeedItem> feed = (List<FeedItem>) request.getAttribute("feed");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Personalized Feed</title>
    <style>
        body { font-family: Arial; background: #f0f4f7; }
        .container { width: 90%; margin: 40px auto; background: #fff; padding: 20px; border-radius: 8px; }
        .feed-item { border:1px solid #ccc; padding:15px; margin-bottom:15px; border-radius:8px; background:#fafafa; }
        h3 { margin:0; }
        p { margin:5px 0; }
        .subscribed { color: green; font-weight: bold; }
        .subscribe-btn { padding:6px 12px; background:#28a745; color:white; border:none; border-radius:4px; cursor:pointer; text-decoration:none; }
        .subscribe-btn:hover { background:#218838; }
    </style>
</head>
<body>
<div class="container">
    <h2>Personalized Feed</h2>
    <%
        if(feed != null && !feed.isEmpty()) {
            for(FeedItem item : feed) {
    %>
        <div class="feed-item">
            <h3><%= item.planTitle %></h3>
            <p><strong>Trainer:</strong> <%= item.trainerName %></p>
            <p><strong>Price:</strong> $<%= item.price %></p>
            <p><strong>Duration:</strong> <%= item.duration %> days</p>
            <p>
            <% if(item.subscribed) { %>
                <span class="subscribed">Subscribed</span>
            <% } else { %>
                <form action="PaymentServlet" method="get" style="display:inline;">
                    <input type="hidden" name="planId" value="<%= item.planId %>">
                    <button class="subscribe-btn" type="submit">Subscribe</button>
                </form>
            <% } %>
            </p>
        </div>
    <%
            }
        } else {
    %>
        <p>No plans from trainers you follow yet.</p>
    <%
        }
    %>
</div>
</body>
</html>
