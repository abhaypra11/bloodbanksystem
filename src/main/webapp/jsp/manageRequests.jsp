<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bloodbank.model.*,java.util.*" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    List requests = (List) request.getAttribute("requests");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Requests - Blood Bank</title>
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
        .card {
            background: #fff; border-radius: 12px;
            padding: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th {
            text-align: left; padding: 12px 14px;
            color: #888; font-weight: 500;
            border-bottom: 2px solid #f0f0f0; font-size: 13px;
        }
        td { padding: 12px 14px; border-bottom: 1px solid #f5f5f5; color: #333; }
        tr:hover td { background: #fafafa; }
        .badge { padding: 3px 10px; border-radius: 20px; font-size: 11px; font-weight: 500; }
        .badge-pending { background: #FEF3C7; color: #92400E; }
        .badge-approved { background: #D1FAE5; color: #065F46; }
        .badge-rejected { background: #FEE2E2; color: #991B1B; }
        .blood-badge {
            background: #FEE2E2; color: #7B0D1E;
            padding: 3px 10px; border-radius: 20px;
            font-size: 12px; font-weight: 600;
        }
        .btn-approve {
            padding: 5px 12px; background: #16A34A;
            color: #fff; border: none; border-radius: 6px;
            font-size: 12px; cursor: pointer; margin-right: 4px;
        }
        .btn-reject {
            padding: 5px 12px; background: #DC2626;
            color: #fff; border: none; border-radius: 6px;
            font-size: 12px; cursor: pointer;
        }
        .btn-approve:hover { background: #15803D; }
        .btn-reject:hover { background: #B91C1C; }
        .success { background: #D1FAE5; color: #065F46; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; }
        .error { background: #FEE2E2; color: #991B1B; padding: 10px 16px; border-radius: 8px; margin-bottom: 16px; font-size: 13px; }
        .logout { margin-top: auto; padding: 16px 20px; }
        .logout a {
            display: flex; align-items: center; gap: 10px;
            color: rgba(255,255,255,0.6); text-decoration: none; font-size: 14px;
        }
        .logout a:hover { color: #fff; }
        .empty { text-align: center; padding: 40px; color: #aaa; font-size: 14px; }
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
        <a href="${pageContext.request.contextPath}/admin?action=stock">
            <i class="fa-solid fa-droplet"></i> Blood Stock
        </a>
        <a href="${pageContext.request.contextPath}/bloodrequest" class="active">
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
        <h2><i class="fa-solid fa-clipboard-list" style="color:#7B0D1E;margin-right:10px"></i>Blood Requests</h2>
        <a href="${pageContext.request.contextPath}/jsp/bloodRequest.jsp"
           style="background:#7B0D1E;color:#fff;padding:9px 18px;border-radius:8px;text-decoration:none;font-size:13px">
            <i class="fa-solid fa-plus"></i> New Request
        </a>
    </div>

    <div class="card">
        <% if (request.getParameter("success") != null) { %>
            <div class="success"><i class="fa-solid fa-check"></i> Request approved successfully!</div>
        <% } %>
        <% if ("insufficient".equals(request.getParameter("error"))) { %>
            <div class="error"><i class="fa-solid fa-triangle-exclamation"></i> Insufficient blood stock!</div>
        <% } %>

        <% if (requests == null || requests.isEmpty()) { %>
            <div class="empty"><i class="fa-solid fa-clipboard" style="font-size:32px;margin-bottom:10px"></i><br>No requests found.</div>
        <% } else { %>
        <table>
            <tr>
                <th>Patient</th>
                <th>Blood Group</th>
                <th>Units</th>
                <th>Hospital</th>
                <th>Contact</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <% for (Object obj : requests) {
                BloodRequest r = (BloodRequest) obj;
            %>
            <tr>
                <td><%= r.getPatientName() %></td>
                <td><span class="blood-badge"><%= r.getBloodGroup() %></span></td>
                <td><%= r.getUnitsRequired() %></td>
                <td><%= r.getHospital() %></td>
                <td><%= r.getContact() %></td>
                <td><span class="badge badge-<%= r.getStatus().toLowerCase() %>"><%= r.getStatus() %></span></td>
                <td>
                    <% if (r.getStatus().equals("PENDING")) { %>
                    <form action="${pageContext.request.contextPath}/bloodrequest" method="post" style="display:inline">
                        <input type="hidden" name="action" value="approve"/>
                        <input type="hidden" name="id" value="<%= r.getId() %>"/>
                        <input type="hidden" name="bloodGroup" value="<%= r.getBloodGroup() %>"/>
                        <input type="hidden" name="units" value="<%= r.getUnitsRequired() %>"/>
                        <button type="submit" class="btn-approve">Approve</button>
                    </form>
                    <form action="${pageContext.request.contextPath}/bloodrequest" method="post" style="display:inline">
                        <input type="hidden" name="action" value="reject"/>
                        <input type="hidden" name="id" value="<%= r.getId() %>"/>
                        <button type="submit" class="btn-reject">Reject</button>
                    </form>
                    <% } else { %>
                        <span style="color:#aaa;font-size:12px">No action</span>
                    <% } %>
                </td>
            </tr>
            <% } %>
        </table>
        <% } %>
    </div>
</div>
</body>
</html>