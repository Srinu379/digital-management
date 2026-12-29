<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Klh View Page</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/issue.css' />">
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
            <ul>
                <li><a href="<c:url value='e-homepage' />">Home</a></li>
                
                
                <li><a href="<c:url value='/' />" class="btn-logout">Home</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <section class="hero">
            <h1>Medical Dashboard</h1>
            <p>Register all the information at a speed</p>
        </section>

        <section class="services-grid">
            <div class="service-card">
                <h2>View Student Issues</h2>
                <a href="<c:url value='view-student-issues' />" class="btn-book">View now</a>
                <a class="btn-book" href="<c:url value='/resources/demo-forms/book-form.html' />">Create record</a>
            </div>
            <div class="service-card">
                <h2>View Faculty Issues</h2>
                <a href="<c:url value='view-faculty-issues' />" class="btn-book">View now</a>
                <a class="btn-book" href="<c:url value='/resources/demo-forms/faculty-form.html' />">Create record</a>
            </div>
            <div class="service-card">
                <h2>View Non-Teaching-Staff</h2>
                <a href="<c:url value='view-non-teaching-staff-issues'/>" class="btn-book">View now</a>
                <a class="btn-book" href="<c:url value='/resources/demo-forms/nonteaching-staff-form.html' />">Create record</a>
            </div>
        </section>
        
        <section class="cta">
            <h2>Need a service not listed here?</h2>
            <p>Contact us for custom solutions tailored to your specific needs.</p>
            
        </section>
    </main>
</body>
</html>