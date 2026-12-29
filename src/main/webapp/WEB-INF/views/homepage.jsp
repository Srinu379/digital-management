<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Medical - Homepage</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/homepage.css' />">
    
    <link rel="stylesheet" href="<c:url value='/resources/css/demo-actions.css' />?v=2">
    <script defer src="<c:url value='/resources/js/demo-actions.js' />?v=2"></script>
    <link rel="icon" type="image/jpeg" href="<c:url value='/resources/images/klh-logo.jpg' />">
</head>
<body><div style="padding:10px;text-align:center;background:#fff4d6;color:#322900">Portfolio demo • Fictional records only • Read-only &nbsp; <a href="<c:url value='/e-homepage'/>">Dashboard</a> &nbsp; <a href="<c:url value='/'/>">Landing page</a></div>
    <header>
        <nav>
            <div class="logo-container">
                <img src="<c:url value='/resources/images/klh-logo.jpg' />" alt="KLH Logo" class="klh-logo">
                <div class="logo">Medical</div>
            </div>
            <label for="check" class="checkbtn">
                <i class="fas fa-bars"></i>
            </label>
            <input type="checkbox" id="check">
            <ul class="nav-menu">
                <li><a href="#overview">Overview</a></li>
                <li><a href="<c:url value='view-issues-page' />">Issues</a></li>
                
                
                <li><a href="<c:url value='/' />" class="btn-logout">Home</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <section id="hero">
            <h1>Welcome to the portfolio demo</h1>
            <p>Read-only dashboard · fictional data only</p>
            <a href="<c:url value='/view-issues-page' />" class="btn-cta">Explore records</a>
            <a class="btn-cta" href="<c:url value='/resources/demo-forms/services.html' />">Register Now</a>
        </section>

        <section id="overview">
            <h2>Dashboard</h2>
            <div class="service-grid">
                <div class="service-card">
                    <i class="fas fa-clipboard-list"></i>
                    <h3>Total Issues</h3>
                    <p class="count">${totalCount}</p>
                </div>
                <div class="service-card">
                    <i class="fas fa-clock"></i>
                    <h3>Male Issues</h3>
                    <p class="count">${maleCount}</p>
                </div>
                <div class="service-card">
                    <i class="fas fa-check-circle"></i>
                    <h3>Female Issues</h3>
                    <p class="count">${femaleCount}</p>
                </div>
            </div>
        </section>

        <section id="quick-actions">
            <h2>Quick Actions</h2>
            <div class="features-grid">
                <div class="feature">
                    <a href="<c:url value='view-all-issues' />" class="btn-cta">View All Issues</a>
                </div>
                <div class="feature">
                    <a href="<c:url value='view-male-issues' />" class="btn-cta">View Male Issues</a>
                </div>
                <div class="feature">
                    <a href="<c:url value='view-medical' />" class="btn-cta">Medical Inventory</a>
                </div>
                <div class="feature">
                    <a href="<c:url value='view-female-issues' />" class="btn-cta">View Female Issues</a>
                </div>
            </div>
        </section>
    </main>
</body>
</html>