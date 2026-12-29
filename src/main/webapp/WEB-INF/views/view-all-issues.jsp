<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaints Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link rel="stylesheet" href="<c:url value='/resources/css/view-all-issues.css' />">
    <link rel="stylesheet" href="<c:url value='/resources/css/demo-actions.css' />?v=2">
    <script defer src="<c:url value='/resources/js/demo-actions.js' />?v=2"></script>
    <link rel="icon" type="image/jpeg" href="<c:url value='/resources/images/klh-logo.jpg' />">
</head>
<body><div style="padding:10px;text-align:center;background:#fff4d6;color:#322900">Portfolio demo • Fictional records only • Read-only &nbsp; <a href="<c:url value='/e-homepage'/>">Dashboard</a> &nbsp; <a href="<c:url value='/'/>">Landing page</a></div>
    <div class="container">
        <h1><i class="fas fa-clipboard-list"></i> Complaints Dashboard</h1>

        <div class="demo-toolbar"><a class="demo-action" href="<c:url value='/resources/demo-forms/services.html' />">Create record</a></div>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>NAME</th>
                        <th>ROLL NO/ID</th>
                        <th>DEPARTMENT</th>
                        <th>DESCRIPTION</th>
                        <th>MEDICINE</th>
                        <th>REGISTERED TIME</th>
                        <th>STATUS</th>
                    <th scope="col">ACTION</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty students || not empty faculty || not empty staff}">
                            <c:forEach items="${students}" var="student">
                                <tr>
                                    <td data-label="Name"><c:out value="${student.studentName}"/></td>
                                    <td data-label="Roll No"><c:out value="${student.rollNo}"/></td>
                                    <td data-label="Department"><c:out value="${student.department}"/></td>
                                    <td data-label="Description"><c:out value="${student.description}"/></td>
                                    <td data-label="Medicine"><c:out value="${student.medicine}"/></td>
                                    <td data-label="Registered Time"><c:out value="${student.createdAt}"/></td>
                                    <td data-label="Status">
                                        <span class="status-badge status-ongoing">Student</span>
                                    </td>
                                    <td data-label="Action"><button type="button" class="demo-action demo-delete" data-demo-delete>Delete</button></td>
                                </tr>
                            </c:forEach>
                            <c:forEach items="${faculty}" var="faculty">
                                <tr>
                                    <td data-label="Name"><c:out value="${faculty.facultyName}"/></td>
                                    <td data-label="ID"><c:out value="${faculty.id}"/></td>
                                    <td data-label="Department"><c:out value="${faculty.department}"/></td>
                                    <td data-label="Description"><c:out value="${faculty.description}"/></td>
                                    <td data-label="Medicine"><c:out value="${faculty.medicine}"/></td>
                                    <td data-label="Registered Time"><c:out value="${faculty.createdAt}"/></td>
                                    <td data-label="Status">
                                        <span class="status-badge status-completed">Faculty</span>
                                    </td>
                                    <td data-label="Action"><button type="button" class="demo-action demo-delete" data-demo-delete>Delete</button></td>
                                </tr>
                            </c:forEach>
                            <c:forEach items="${staff}" var="staff">
                                <tr>
                                    <td data-label="Name"><c:out value="${staff.facultyName}"/></td>
                                    <td data-label="ID"><c:out value="${staff.id}"/></td>
                                    <td data-label="Department"><c:out value="${staff.department}"/></td>
                                    <td data-label="Description"><c:out value="${staff.description}"/></td>
                                    <td data-label="Medicine"><c:out value="${staff.medicine}"/></td>
                                    <td data-label="Registered Time"><c:out value="${staff.createdAt}"/></td>
                                    <td data-label="Status">
                                        <span class="status-badge status-due">Staff</span>
                                    </td>
                                    <td data-label="Action"><button type="button" class="demo-action demo-delete" data-demo-delete>Delete</button></td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="8" class="no-complaints">No Complaints</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>