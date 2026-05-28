<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bloodbank.model.*,java.util.*" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    List stock = (List) request.getAttribute("stock");
    List donors = (List) request.getAttribute("donors");
    List requests = (List) request.getAttribute("requests");
    List pending = (List) request.getAttribute("pendingRequests");
    int donorCount = donors != null ? donors.size() : 0;
    int pendingCount = pending != null ? pending.size() : 0;
    int requestCount = requests != null ? requests.size() : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Blood Bank</title>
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
            border-left: 3px solid transparent;
            transition: all 0.2s;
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
        .topbar span { font-size: 13px; color: #888; }
        .stats { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 24px; }
        .stat-card {
            background: #fff; padding: 20px 24px; border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
            display: flex; align-items: center; gap: 16px;
        }
        .stat-icon {
            width: 48px; height: 48px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 20px;
        }
        .stat-info h3 { font-size: 24px; font-weight: 600; color: #333; }
        .stat-info p { font-size: 13px; color: #888; margin-top: 2px; }
        .grid2 { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .card {
            background: #fff; border-radius: 12px;
            padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
        .card h3 { font-size: 15px; font-weight: 600; color: #333; margin-bottom: 16px; }
        .blood-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 8px; }
        .blood-item {
            text-align: center; padding: 12px 8px;
            border: 1.5px solid #eee; border-radius: 8px;
        }
        .blood-item .type { font-size: 14px; font-weight: 600; color: #7B0D1E; }
        .blood-item .units { font-size: 12px; color: #888; margin-top: 2px; }
        .blood-bar { height: 4px; background: #eee; border-radius: 2px; margin-top: 8px; overflow: hidden; }
        .blood-bar-fill { height: 100%; border-radius: 2px; background: #16A34A; }
        table { width: 100%; border-collapse: collapse; font-size: 13px; }
        th { text-align: left; padding: 10px 12px; color: #888; font-weight: 500; border-bottom: 1px solid #eee; }
        td { padding: 10px 12px; border-bottom: 1px solid #f5f5f5; color: #333; }
        .badge {
            padding: 3px 10px; border-radius: 20px; font-size: 11px; font-weight: 500;
        }
        .badge-pending { background: #FEF3C7; color: #92400E; }
        .badge-approved { background: #D1FAE5; color: #065F46; }
        .badge-rejected { background: #FEE2E2; color: #991B1B; }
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
        <a href="${pageContext.request.contextPath}/admin?action=dashboard" class="active">
            <i class="fa-solid fa-gauge"></i> Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/admin?action=donors">
            <i class="fa-solid fa-users"></i> Donors
        </a>
        <a href="${pageContext.request.contextPath}/admin?action=stock">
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
        <h2>Dashboard Overview</h2>
        <span>Welcome, Admin!</span>
    </div>

    <div class="stats">
        <div class="stat-card">
            <div class="stat-icon" style="background:#FEE2E2">
                <i class="fa-solid fa-users" style="color:#7B0D1E"></i>
            </div>
            <div class="stat-info">
                <h3><%= donorCount %></h3>
                <p>Total Donors</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon" style="background:#FEF3C7">
                <i class="fa-solid fa-clipboard-list" style="color:#D97706"></i>
            </div>
            <div class="stat-info">
                <h3><%= pendingCount %></h3>
                <p>Pending Requests</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon" style="background:#D1FAE5">
                <i class="fa-solid fa-droplet" style="color:#16A34A"></i>
            </div>
            <div class="stat-info">
                <h3><%= requestCount %></h3>
                <p>Total Requests</p>
            </div>
        </div>
    </div>

    <div class="grid2">
        <div class="card">
            <h3><i class="fa-solid fa-droplet" style="color:#7B0D1E;margin-right:8px"></i>Blood Stock</h3>
            <div class="blood-grid">
                <%
                    if (stock != null) {
                        for (Object obj : stock) {
                            BloodStock s = (BloodStock) obj;
                            int pct = Math.min(s.getUnitsAvailable(), 100);
                %>
                <div class="blood-item">
                    <div class="type"><%= s.getBloodGroup() %></div>
                    <div class="units"><%= s.getUnitsAvailable() %> units</div>
                    <div class="blood-bar">
                        <div class="blood-bar-fill" style="width:<%= pct %>%;
                        background:<%= pct < 20 ? "#DC2626" : pct < 50 ? "#D97706" : "#16A34A" %>">                        </div>
                    </div>
                </div>
                <% } } %>
            </div>
        </div>

        <div class="card">
            <h3><i class="fa-solid fa-clipboard-list" style="color:#7B0D1E;margin-right:8px"></i>Recent Requests</h3>
            <table>
                <tr>
                    <th>Patient</th>
                    <th>Blood</th>
                    <th>Units</th>
                    <th>Status</th>
                </tr>
                <%
                    if (requests != null) {
                        int count = 0;
                        for (Object obj : requests) {
                            if (count++ >= 5) break;
                            BloodRequest r = (BloodRequest) obj;
                %>
                <tr>
                    <td><%= r.getPatientName() %></td>
                    <td><%= r.getBloodGroup() %></td>
                    <td><%= r.getUnitsRequired() %></td>
                    <td>
                        <span class="badge badge-<%= r.getStatus().toLowerCase() %>">
                            <%= r.getStatus() %>
                        </span>
                    </td>
                </tr>
                <% } } %>
            </table>
        </div>
    </div>
</div>
</body>
</html>