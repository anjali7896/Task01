<!DOCTYPE html>
<html>
<head>
    <title>Signup</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/style.css">
</head>
<body>

<div class="container">
    <h2>Signup</h2>

    <form action="signup" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>

        <select name="role" required>
            <option value="">Select Role</option>
            <option value="user">User</option>
            <option value="trainer">Trainer</option>
        </select>

        <button type="submit">Signup</button>
    </form>

    <a href="login.jsp">Already have an account? Login</a>
</div>

</body>
</html>
