<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>StudentHub - Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        .card { border: 1px solid #ddd; padding: 14px; margin-bottom: 10px; border-radius: 6px; }
        table { border-collapse: collapse; width: 60%; margin-top: 8px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f5f5f5; }
    </style>
</head>
<body>
<h1>Dashboard tong quan</h1>

<div class="card">
    <strong>Tong so sinh vien:</strong> ${stats.totalStudents}
</div>

<div class="card">
    <strong>GPA trung binh:</strong> ${stats.averageGpa}
</div>

<div class="card">
    <strong>Thu khoa:</strong>
    <c:choose>
        <c:when test="${stats.topStudent != null}">
            ${stats.topStudent.fullName} (${stats.topStudent.studentCode}) - GPA: ${stats.topStudent.gpa}
        </c:when>
        <c:otherwise>Chua co du lieu</c:otherwise>
    </c:choose>
</div>

<h2>Ti le theo trang thai</h2>
<table>
    <thead>
    <tr>
        <th>Trang thai</th>
        <th>Phan tram</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${stats.statusPercentages}" var="entry">
        <tr>
            <td>${entry.key}</td>
            <td>${entry.value}%</td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<p style="margin-top: 14px;">
    <a href="${pageContext.request.contextPath}/students">Quay lai danh sach</a>
</p>
</body>
</html>
