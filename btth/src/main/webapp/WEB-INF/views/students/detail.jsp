<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>StudentHub - Chi tiet sinh vien</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        table { border-collapse: collapse; width: 60%; }
        td { border: 1px solid #ddd; padding: 10px; }
        td:first-child { width: 220px; background-color: #f5f5f5; font-weight: bold; }
        .actions { margin-top: 16px; }
    </style>
</head>
<body>
<h1>Chi tiet sinh vien</h1>

<table>
    <tr><td>ID</td><td>${student.id}</td></tr>
    <tr><td>Ho ten</td><td>${student.fullName}</td></tr>
    <tr><td>Ma SV</td><td>${student.studentCode}</td></tr>
    <tr><td>Khoa</td><td>${student.faculty}</td></tr>
    <tr><td>Nam nhap hoc</td><td>${student.enrollmentYear}</td></tr>
    <tr><td>GPA</td><td>${student.gpa}</td></tr>
    <tr><td>Trang thai</td><td>${student.status}</td></tr>
</table>

<div class="actions">
    <a href="${pageContext.request.contextPath}/students">Quay lai danh sach</a>
</div>
</body>
</html>
