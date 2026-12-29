<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Medical Demo - Welcome</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<c:url value='/resources/css/landing-page.css' />">
</head>
<body><div style="padding:10px;text-align:center;background:#fff4d6;color:#322900">Portfolio demo • Fictional records only • Read-only &nbsp; <a href="<c:url value='/e-homepage'/>">Dashboard</a> &nbsp; <a href="<c:url value='/'/>">Landing page</a></div>
    <div class="container">
        <nav>
            <img src="<c:url value='/resources/images/klh-logo.jpg' />" alt="KLH Logo" class="klh-logo">
            <div class="logo">Medical Center</div>
            <div class="nav-links">
                
                
            </div>
        </nav>

        <div class="main-content">
            <div class="text-content">
                <h1>Welcome to<br><span class="highlight">Medical</span> Center</h1>
                <p>Portfolio demonstration with fictional records. No medical services are offered, no personal data is collected, and all data is read-only.</p>
                <div class="auth-buttons">
                    <a href="<c:url value='/e-homepage' />" class="btn btn-primary">Open demo</a>
                    
                </div>
            </div>

            <div class="image-section">
                <div class="circle-bg">
                    <img src="<c:url value='/resources/images/doctor.jpg' />" 
                         alt="Professional Medical Staff" 
                         class="doctor-image">
                </div>
            </div>
        </div>
    </div>
</body>
</html>