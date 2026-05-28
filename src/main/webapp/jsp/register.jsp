<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Bank - Register</title>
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
            padding: 20px;
        }
        .register-box {
            background: #fff;
            padding: 40px;
            border-radius: 16px;
            width: 500px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        .logo { text-align: center; margin-bottom: 24px; }
        .logo i { font-size: 40px; color: #7B0D1E; }
        .logo h2 { color: #7B0D1E; font-size: 20px; margin-top: 8px; }
        .grid { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
        .full { grid-column: span 2; }
        .form-group { margin-bottom: 4px; }
        label { font-size: 13px; color: #555; font-weight: 500; display: block; margin-bottom: 5px; }
        input, select, textarea {
            width: 100%; padding: 10px 14px;
            border: 1.5px solid #ddd; border-radius: 8px;
            font-size: 14px; outline: none;
            transition: border 0.2s;
        }
        input:focus, select:focus, textarea:focus { border-color: #7B0D1E; }
        textarea { resize: none; height: 70px; }
        .btn {
            width: 100%; padding: 12px;
            background: #7B0D1E; color: #fff;
            border: none; border-radius: 8px;
            font-size: 15px; font-weight: 500;
            cursor: pointer; margin-top: 12px;
            transition: background 0.2s;
        }
        .btn:hover { background: #a01025; }
        .error { background: #FEE2E2; color: #991B1B; padding: 10px; border-radius: 8px; font-size: 13px; margin-bottom: 14px; text-align: center; }
        .login-link { text-align: center; margin-top: 14px; font-size: 13px; color: #888; }
        .login-link a { color: #7B0D1E; text-decoration: none; font-weight: 500; }
    </style>
</head>
<body>
<div class="register-box">
    <div class="logo">
        <i class="fa-solid fa-heart-pulse"></i>
        <h2>Donor Registration</h2>
    </div>

    <% if (request.getParameter("error") != null) { %>
        <div class="error">Registration failed! Email may already exist.</div>
    <% } %>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <div class="grid">
            <div class="form-group full">
                <label>Full Name</label>
                <input type="text" name="name" placeholder="Enter full name" required/>
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="Enter email" required/>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter password" required/>
            </div>
            <div class="form-group">
                <label>Blood Group</label>
                <select name="bloodGroup" required>
                    <option value="">Select</option>
                    <option>A+</option><option>A-</option>
                    <option>B+</option><option>B-</option>
                    <option>AB+</option><option>AB-</option>
                    <option>O+</option><option>O-</option>
                </select>
            </div>
            <div class="form-group">
                <label>Age</label>
                <input type="number" name="age" placeholder="Enter age" min="18" max="65" required/>
            </div>
            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" placeholder="Enter phone" required/>
            </div>
            <div class="form-group">
                <label>Gender</label>
                <select name="gender">
                    <option value="">Select</option>
                    <option>Male</option>
                    <option>Female</option>
                    <option>Other</option>
                </select>
            </div>
            <div class="form-group full">
                <label>Address</label>
                <textarea name="address" placeholder="Enter address"></textarea>
            </div>
        </div>
        <button type="submit" class="btn">Register</button>
    </form>

    <div class="login-link">
        Already registered? <a href="${pageContext.request.contextPath}/login">Login here</a>
    </div>
</div>
</body>
</html>