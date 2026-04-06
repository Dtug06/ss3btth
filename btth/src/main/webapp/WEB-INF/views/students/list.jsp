<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>StudentHub - Danh sach sinh vien</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 100%; margin-top: 12px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f5f5f5; }
        .toolbar a { margin-right: 10px; }
        .status-dang-hoc { color: #2e7d32; font-weight: bold; }
        .status-bao-luu { color: #ef6c00; font-weight: bold; }
        .status-tot-nghiep { color: #1565c0; font-weight: bold; }
        .note { margin-top: 10px; color: #444; }
        .alert { color: #b71c1c; margin-top: 10px; }
    </style>
</head>
<body>
<h1>StudentHub - Quan ly sinh vien</h1>

<div class="toolbar">
    <a href="${pageContext.request.contextPath}/students">Tat ca</a>
    <a href="${pageContext.request.contextPath}/students?sortBy=name">Sap xep ten A-Z</a>
    <a href="${pageContext.request.contextPath}/students?sortBy=gpa">Sap xep GPA giam dan</a>
    <a href="${pageContext.request.contextPath}/students?faculty=CNTT">Loc khoa CNTT</a>
    <a href="${pageContext.request.contextPath}/dashboard">Xem Dashboard</a>
</div>

<c:if test="${notFound}">
    <p class="alert">Khong tim thay sinh vien voi ID yeu cau.</p>
</c:if>

<p class="note">Tim thay ${resultCount} sinh vien phu hop.</p>

<table>
    <thead>
    <tr>
        <th>STT</th>
        <th>Ma SV</th>
        <th>Ho ten</th>
        <th>Khoa</th>
        <th>Nam nhap hoc</th>
        <th>GPA</th>
        <th>Trang thai</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${students}" var="student" varStatus="loop">
        <tr>
            <td>${loop.index + 1}</td>
            <td>${student.studentCode}</td>
            <td>
                <a href="${pageContext.request.contextPath}/students/detail?id=${student.id}">
                        ${student.fullName}
                </a>
            </td>
            <td>${student.faculty}</td>
            <td>${student.enrollmentYear}</td>
            <td>${student.gpa}</td>
            <td>
                <c:choose>
                    <c:when test="${student.status eq 'Dang hoc'}">
                        <span class="status-dang-hoc">${student.status}</span>
                    </c:when>
                    <c:when test="${student.status eq 'Bao luu'}">
                        <span class="status-bao-luu">${student.status}</span>
                    </c:when>
                    <c:otherwise>
                        <span class="status-tot-nghiep">${student.status}</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>
