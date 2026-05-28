<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Bank - Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #7B0D1E, #c0392b);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-box {
            background: #fff;
            padding: 40px;
            border-radius: 16px;
            width: 400px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        .logo { text-align: center; margin-bottom: 24px; }
        .logo i { font-size: 48px; color: #7B0D1E; }
        .logo h2 { color: #7B0D1E; font-size: 22px; margin-top: 8px; }
        .logo p { color: #888; font-size: 13px; }
        .form-group { margin-bottom: 16px; }
        label { font-size: 13px; color: #555; font-weight: 500; display: block; margin-bottom: 6px; }
        input, select {
            width: 100%; padding: 10px 14px;
            border: 1.5px solid #ddd; border-radius: 8px;
            font-size: 14px; outline: none;
            transition: border 0.2s;
        }
        input:focus, select:focus { border-color: #7B0D1E; }
        .btn {
            width: 100%; padding: 12px;
            background: #7B0D1E; color: #fff;
            border: none; border-radius: 8px;
            font-size: 15px; font-weight: 500;
            cursor: pointer; margin-top: 8px;
            transition: background 0.2s;
        }
        .btn:hover { background: #a01025; }
        .error { background: #FEE2E2; color: #991B1B; padding: 10px; border-radius: 8px; font-size: 13px; margin-bottom: 14px; text-align: center; }
        .success { background: #D1FAE5; color: #065F46; padding: 10px; border-radius: 8px; font-size: 13px; margin-bottom: 14px; text-align: center; }
        .register-link { text-align: center; margin-top: 16px; font-size: 13px; color: #888; }
        .register-link a { color: #7B0D1E; text-decoration: none; font-weight: 500; }
    </style>
</head>
<body>
<div class="login-box">
    <div class="logo">
        <i class="fa-solid fa-heart-pulse"></i>
        <h2>Blood Bank System</h2>
        <p>Login to your account</p>
    </div>

    <% if (request.getParameter("error") != null) { %>
        <div class="error">Invalid username or password!</div>
    <% } %>
    <% if (request.getParameter("registered") != null) { %>
        <div class="success">Registered successfully! Please login.</div>
    <% } %>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="form-group">
            <label>Login As</label>
            <select name="role">
                <option value="admin">Admin</option>
                <option value="donor">Donor</option>
            </select>
        </div>
        <div class="form-group">
            <label>Username / Email</label>
            <input type="text" name="username" placeholder="Enter username or email" required/>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required/>
        </div>
        <button type="submit" class="btn">Login</button>
    </form>

    <div class="register-link">
        New donor? <a href="${pageContext.request.contextPath}/register">Register here</a>
    </div>
</div>
</body>
</html>