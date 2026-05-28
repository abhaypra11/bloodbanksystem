<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bloodbank.model.*,java.util.*" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    List stock = (List) request.getAttribute("stock");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Blood Stock - Blood Bank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; display: flex; }
        .sidebar {
            width: 220px; background: #7B0D1E; min-height: 100vh;
            display: flex; flex-direction: column; position: fixed;
        }
        .sidebar-logo {
            padding: 24px 20px; border-bottom: 1px solid rgba(255,255,255,0.1);
            color: #fff; text-align: center;
        }
        .sidebar-logo i { font-size: 32px; color: #FF6B6B; }
        .sidebar-logo h3 { font-size: 14px; margin-top: 8px; }
        .nav a {
            display: flex; align-items: center; gap: 12px;
            padding: 14px 20px; color: rgba(255,255,255,0.7);
            text-decoration: none; font-size: 14px;
            border-left: 3px solid transparent; transition: all 0.2s;
        }
        .nav a:hover, .nav a.active {
            background: rgba(255,255,255,0.1);
            color: #fff; border-left: 3px solid #FF6B6B;
        }
        .main { margin-left: 220px; flex: 1; padding: 24px; }
        .topbar {
            display: flex; justify-content: space-between; align-items: center;
            background: #fff; padding: 16px 24px; border-radius: 12px;
            margin-bottom: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
        .topbar h2 { font-size: 18px; color: #333; }
        .grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; margin-bottom: 24px; }
        .blood-card {
            background: #fff; border-radius: 12px;
            padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.06);
            text-align: center;
        }
        .blood-type { font-size: 28px; font-weight: 700; color: #7B0D1E; }
        .blood-units { font-size: 13px; color: #888; margin-top: 4px; }
        .blood-bar { height: 6px; background: #eee; border-radius: 3px; margin: 12px 0; overflow: hidden; }
        .blood-bar-fill { height: 100%; border-radius: 3px; }
        .status { font-size: 11px; font-weight: 500; padding: 3px 10px; border-radius: 20px; }
        .status-low { background: #FEE2E2; color: #991B1B; }
        .status-medium { background: #FEF3C7; color: #92400E; }
        .status-good { background: #D1FAE5; color: #065F46; }
        .card {
            background: #fff; border-radius: 12px;
            padding: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
        .card h3 { font-size: 15px; font-weight: 600; color: #333; margin-bottom: 16px; }
        .update-form { display: flex; gap: 12px; align-items: flex-end; flex-wrap: wrap; }
        .form-group { display: flex; flex-direction: column; gap: 6px; }
        label { font-size: 13px; color: #555; font-weight: 500; }
        select, input {
            padding: 10px 14px; border: 1.5px solid #ddd;
            border-radius: 8px; font-size: 14px; outline: none;
        }
        select:focus, input:focus { border-color: #7B0D1E; }
        .btn {
            padding: 10px 24px; background: #7B0D1E;
            color: #fff; border: none; border-radius: 8px;
            font-size: 14px; cursor: pointer; font-weight: 500;
        }
        .btn:hover { background: #a01025; }
        .logout { margin-top: auto; padding: 16px 20px; }
        .logout a {
            display: flex; align-items: center; gap: 10px;
            color: rgba(255,255,255,0.6); text-decoration: none; font-size: 14px;
        }
        .logout a:hover { color: #fff; }
    </style>
</head>
<body>
<div class="sidebar">
    <div class="sidebar-logo">
        <i class="fa-solid fa-heart-pulse"></i>
        <h3>Blood Bank System</h3>
    </div>
    <div class="nav">
        <a href="${pageContext.request.contextPath}/admin?action=dashboard">
            <i class="fa-solid fa-gauge"></i> Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/admin?action=donors">
            <i class="fa-solid fa-users"></i> Donors
        </a>
        <a href="${pageContext.request.contextPath}/admin?action=stock" class="active">
            <i class="fa-solid fa-droplet"></i> Blood Stock
        </a>
        <a href="${pageContext.request.contextPath}/bloodrequest">
            <i class="fa-solid fa-clipboard-list"></i> Requests
        </a>
        <a href="${pageContext.request.contextPath}/jsp/map.jsp">
            <i class="fa-solid fa-map-pin"></i> Map View
        </a>
    </div>
    <div class="logout">
        <a href="${pageContext.request.contextPath}/admin?action=logout">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </div>
</div>

<div class="main">
    <div class="topbar">
        <h2><i class="fa-solid fa-droplet" style="color:#7B0D1E;margin-right:10px"></i>Blood Stock</h2>
    </div>

    <div class="grid">
        <%
            if (stock != null) {
                for (Object obj : stock) {
                    BloodStock s = (BloodStock) obj;
                    int units = s.getUnitsAvailable();
                    int pct = Math.min(units, 100);
                    String color = units < 20 ? "#DC2626" : units < 50 ? "#D97706" : "#16A34A";
                    String statusClass = units < 20 ? "status-low" : units < 50 ? "status-medium" : "status-good";
                    String statusText = units < 20 ? "Low" : units < 50 ? "Medium" : "Good";
        %>
        <div class="blood-card">
            <div class="blood-type"><%= s.getBloodGroup() %></div>
            <div class="blood-units"><%= units %> units available</div>
            <div class="blood-bar">
                <div class="blood-bar-fill" style="width:<%= pct %>%;background:<%= color %>"></div>
            </div>
            <span class="status <%= statusClass %>"><%= statusText %></span>
        </div>
        <% } } %>
    </div>

    <div class="card">
        <h3><i class="fa-solid fa-plus" style="color:#7B0D1E;margin-right:8px"></i>Update Blood Stock</h3>
        <form action="${pageContext.request.contextPath}/admin" method="post" class="update-form">
            <input type="hidden" name="action" value="updateStock"/>
            <div class="form-group">
                <label>Blood Group</label>
                <select name="bloodGroup">
                    <option>A+</option><option>A-</option>
                    <option>B+</option><option>B-</option>
                    <option>AB+</option><option>AB-</option>
                    <option>O+</option><option>O-</option>
                </select>
            </div>
            <div class="form-group">
                <label>Units to Add</label>
                <input type="number" name="units" min="1" placeholder="Enter units" style="width:150px"/>
            </div>
            <button type="submit" class="btn">Update Stock</button>
        </form>
    </div>
</div>
</body>
</html>