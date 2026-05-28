<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Request Submitted - Blood Bank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #7B0D1E, #c0392b);
            min-height: 100vh; display: flex;
            align-items: center; justify-content: center;
        }
        .box {
            background: #fff; padding: 50px 40px;
            border-radius: 16px; width: 420px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            text-align: center;
        }
        .icon { font-size: 60px; color: #16A34A; margin-bottom: 16px; }
        h2 { color: #333; font-size: 22px; margin-bottom: 10px; }
        p { color: #888; font-size: 14px; line-height: 1.6; margin-bottom: 24px; }
        .btn {
            display: inline-block; padding: 12px 28px;
            background: #7B0D1E; color: #fff;
            border-radius: 8px; text-decoration: none;
            font-size: 14px; font-weight: 500;
        }
        .btn:hover { background: #a01025; }
    </style>
</head>
<body>
<div class="box">
    <div class="icon"><i class="fa-solid fa-circle-check"></i></div>
    <h2>Request Submitted!</h2>
    <p>Your blood request has been submitted successfully. The admin will review and approve it shortly.</p>
    <a href="${pageContext.request.contextPath}/admin?action=dashboard" class="btn">
        <i class="fa-solid fa-gauge"></i> Go to Dashboard
    </a>
</div>
</body>
</html>