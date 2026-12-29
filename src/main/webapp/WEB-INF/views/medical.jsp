<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medicine Inventory Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link rel="stylesheet" href="<c:url value='/resources/css/medical.css' />">
    <link rel="stylesheet" href="<c:url value='/resources/css/demo-actions.css' />?v=2">
    <script defer src="<c:url value='/resources/js/demo-actions.js' />?v=2"></script>
    <link rel="icon" type="image/jpeg" href="<c:url value='/resources/images/klh-logo.jpg' />">
</head>
<body><div style="padding:10px;text-align:center;background:#fff4d6;color:#322900">Portfolio demo • Fictional records only • Read-only &nbsp; <a href="<c:url value='/e-homepage'/>">Dashboard</a> &nbsp; <a href="<c:url value='/'/>">Landing page</a></div>
    <div class="container">
        <main class="main-content">
            <div class="header">
			    <h1 class="page-title">Medicine Inventory</h1>
			    <form action="<c:url value='search-medicine'/>" method="GET">
			        <input type="search" name="query" class="search-bar" placeholder="Search medicines...">
			    </form>
			</div>

            <div class="demo-toolbar"><a class="demo-action" href="<c:url value='/resources/demo-forms/medical-register-form.html' />">Add medicine</a></div>
        <div class="tabs">
                <div class="tab active">Current Stock</div>
                <div class="tab">Low Stock</div>
            </div>

            <div class="appointments-table">
                <table>
                    <thead>
                        <tr>
                            <th>MEDICINE ID</th>
                            <th>MEDICINE NAME</th>
                            <th>QUANTITY</th>
                            <th>DESCRIPTION</th>
                            <th>EXPIRY DATE</th>
                            <th>REGISTERED TIME</th>
                            <th>STATUS</th>
                            
                        <th scope="col">ACTION</th>
                    </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty medicines}">
                                <c:forEach items="${medicines}" var="medicine">
                                    <tr>
                                        <td><c:out value="${medicine.id}"/></td>
                                        <td><c:out value="${medicine.medicineName}"/></td>
                                        <td>
                                            <span class="status-badge ${medicine.quantity < 20 ? 'status-due' : 'status-completed'}">
                                                ${medicine.quantity}
                                            </span>
                                        </td>
                                        <td><c:out value="${medicine.description}"/></td>
                                        <td><c:out value="${medicine.expiryDate}"/></td>
                                        <td><c:out value="${medicine.createdAt}"/></td>
                                        <td>
                                            <span class="status-badge ${medicine.quantity < 20 ? 'status-due' : 'status-ongoing'}">
                                                ${medicine.quantity < 20 ? 'Low Stock' : 'In Stock'}
                                            </span>
                                        </td>
                                        
                                        <td data-label="Action"><button type="button" class="delete-btn" data-demo-delete aria-label="Delete medicine"><i class="fas fa-trash-alt" aria-hidden="true"></i></button></td>
                                </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="8" class="no-data">No Medicines Available</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</body>
</html>