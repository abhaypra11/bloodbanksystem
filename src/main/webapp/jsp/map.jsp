<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Map - Blood Bank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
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
        .map-container {
            background: #fff; border-radius: 12px;
            padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
        #map { height: 520px; border-radius: 10px; }
        .legend {
            display: flex; gap: 20px; margin-bottom: 14px;
            font-size: 13px; color: #555;
        }
        .legend-item { display: flex; align-items: center; gap: 6px; }
        .legend-dot { width: 12px; height: 12px; border-radius: 50%; }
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
        <a href="${pageContext.request.contextPath}/admin?action=stock">
            <i class="fa-solid fa-droplet"></i> Blood Stock
        </a>
        <a href="${pageContext.request.contextPath}/bloodrequest">
            <i class="fa-solid fa-clipboard-list"></i> Requests
        </a>
        <a href="${pageContext.request.contextPath}/jsp/map.jsp" class="active">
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
        <h2><i class="fa-solid fa-map-pin" style="color:#7B0D1E;margin-right:10px"></i>Nearby Blood Banks & Hospitals</h2>
    </div>

    <div class="map-container">
        <div class="legend">
            <div class="legend-item">
                <div class="legend-dot" style="background:#7B0D1E"></div> Your Location
            </div>
            <div class="legend-item">
                <div class="legend-dot" style="background:#DC2626"></div> Hospital
            </div>
            <div class="legend-item">
                <div class="legend-dot" style="background:#16A34A"></div> Blood Bank
            </div>
        </div>
        <div id="map"></div>
    </div>
</div>

<script>
    var map = L.map('map').setView([12.9716, 77.5946], 13);

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '© OpenStreetMap contributors'
    }).addTo(map);

    // Your location marker
    var yourIcon = L.circleMarker([12.9716, 77.5946], {
        color: '#7B0D1E', fillColor: '#7B0D1E',
        fillOpacity: 1, radius: 10
    }).addTo(map).bindPopup('<b>Your Blood Bank</b>');

    // Sample hospitals - replace with real data from DB
    var hospitals = [
        { name: "City Hospital", lat: 12.9800, lng: 77.5900, type: "hospital" },
        { name: "Apollo Hospital", lat: 12.9650, lng: 77.6000, type: "hospital" },
        { name: "Red Cross Blood Bank", lat: 12.9750, lng: 77.6100, type: "bloodbank" },
        { name: "District Blood Bank", lat: 12.9600, lng: 77.5800, type: "bloodbank" }
    ];

    hospitals.forEach(function(h) {
        var color = h.type === "hospital" ? "#DC2626" : "#16A34A";
        L.circleMarker([h.lat, h.lng], {
            color: color, fillColor: color,
            fillOpacity: 0.85, radius: 8
        }).addTo(map).bindPopup('<b>' + h.name + '</b><br>Type: ' + h.type);
    });

    // Get user's real location
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(function(pos) {
            var lat = pos.coords.latitude;
            var lng = pos.coords.longitude;
            map.setView([lat, lng], 13);
            L.circleMarker([lat, lng], {
                color: '#7B0D1E', fillColor: '#7B0D1E',
                fillOpacity: 1, radius: 10
            }).addTo(map).bindPopup('<b>Your Current Location</b>').openPopup();
        });
    }
</script>
</body>
</html>