# Blood Bank Management System

A web-based Blood Bank Management System built with Java Servlets, JSP, JDBC and PostgreSQL.

## Features
- Admin login & dashboard
- Donor registration & management
- Blood stock tracking (all 8 blood groups)
- Blood request management (approve/reject)
- Inter-bank blood requests
- Map view with nearby hospitals & blood banks (Leaflet.js)

## Tech Stack
- Java 23
- Jakarta Servlets + JSP
- JDBC
- PostgreSQL
- Apache Tomcat 10.1
- Leaflet.js (OpenStreetMap)

## Setup Instructions

### 1. Clone the repository
git clone https://github.com/yourusername/bloodbanksystem.git

### 2. Setup Database
- Install PostgreSQL
- Create a database called bloodbank_db
- Run the SQL script from sql/bloodbank.sql

### 3. Configure Database Connection
- Copy DBConnectionExample.java to DBConnection.java
- Open DBConnection.java and fill in your credentials:
  - URL: jdbc:postgresql://localhost:5432/bloodbank_db
  - USER: your_postgres_username
  - PASS: your_postgres_password

### 4. Add PostgreSQL JDBC Driver
- Download postgresql-42.7.11.jar from jdbc.postgresql.org
- Place it in src/main/webapp/WEB-INF/lib/

### 5. Deploy on Tomcat
- Import project into Eclipse Enterprise Edition
- Add Apache Tomcat 10.1 as server
- Run on Server
- Open http://localhost:8080/bloodbanksystem/

## Default Admin Login
- Username: admin
- Password: admin123

## Project Structure
```
src/main/java/com/bloodbank/
├── util/DBConnection.java        ← NOT in GitHub (add your own)
├── util/DBConnectionExample.java ← Template for DBConnection.java
├── model/                        ← Donor, BloodStock, BloodRequest...
├── dao/                          ← Database queries
└── servlet/                      ← Business logic
```