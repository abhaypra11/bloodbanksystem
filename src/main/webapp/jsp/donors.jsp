<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bloodbank.model.*,java.util.*" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
        return;
    }
    List donors = (List) request.getAttribute("donors");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Donors - Blood Bank</title>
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
        .search-bar {
            width: 300px; padding: 9px 14px;
            border: 1.5px solid #ddd; border-radius: 8px;
            font-size: 14px; outline: none;
        }
        .search-bar:focus { border-color: #7B0D1E; }
        table { width: 100%; border-collapse: collapse; font-size: 14px; margin-top: 16px; }
        th {
            text-align: left; padding: 12px 14px;
            color: #888; font-weight: 500;
            border-bottom: 2px solid #f0f0f0; font-size: 13px;
        }
        td { padding: 12px 14px; border-bottom: 1px solid #f5f5f5; color: #333; }
        tr:hover td { background: #fafafa; }
        .blood-badge {
            background: #FEE2E2; color: #7B0D1E;
            padding: 3px 10px; border-radius: 20px;
            font-size: 12px; font-weight: 600;
        }
        .avatar {
            width: 32px; height: 32px; border-radius: 50%;
            background: #F3E8FF; color: #6B21A8;
            display: inline-flex; align-items: center;
            justify-content: center; font-size: 12px;
            font-weight: 600; margin-right: 8px;
        }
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
        <a href="${pageContext.request.contextPath}/admin?action=donors" class="active">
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
        <h2><i class="fa-solid fa-users" style="color:#7B0D1E;margin-right:10px"></i>Donors</h2>
        <input class="search-bar" type="text" id="search" placeholder="Search donors..." onkeyup="searchTable()"/>
    </div>

    <div class="card">
        <% if (donors == null || donors.isEmpty()) { %>
            <div class="empty"><i class="fa-solid fa-users-slash" style="font-size:32px;margin-bottom:10px"></i><br>No donors registered yet.</div>
        <% } else { %>
        <table id="donorTable">
            <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Blood Group</th>
                <th>Age</th>
                <th>Phone</th>
                <th>Gender</th>
                <th>Registered</th>
            </tr>
            <% for (Object obj : donors) {
                Donor d = (Donor) obj;
                String initials = d.getName().length() >= 2 ?
                    d.getName().substring(0,2).toUpperCase() : d.getName().toUpperCase();
            %>
            <tr>
                <td>
                    <span class="avatar"><%= initials %></span>
                    <%= d.getName() %>
                </td>
                <td><%= d.getEmail() %></td>
                <td><span class="blood-badge"><%= d.getBloodGroup() %></span></td>
                <td><%= d.getAge() %></td>
                <td><%= d.getPhone() %></td>
                <td><%= d.getGender() %></td>
                <td><%= d.getCreatedAt() != null ? d.getCreatedAt().toString().substring(0,10) : "-" %></td>
            </tr>
            <% } %>
        </table>
        <% } %>
    </div>
</div>

<script>
function searchTable() {
    var input = document.getElementById("search").value.toLowerCase();
    var rows = document.querySelectorAll("#donorTable tr:not(:first-child)");
    rows.forEach(function(row) {
        row.style.display = row.innerText.toLowerCase().includes(input) ? "" : "none";
    });
}
</script>
</body>
</html>