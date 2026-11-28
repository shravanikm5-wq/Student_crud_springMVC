<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Product</title>
</head>
<body>
    <form action="${pageContext.request.contextPath}/save" method="post">
        Name:<input type="text" name="name" required>
        <br><br>
        Fees:
        <input type="number" name="fees" min="0" step="0.01" required>
        <br><br>
        Course:
        <input type="text" name="course" min="0" step="1" required>
        <br><br>
        <input type="submit" value="Save">
    </form>
</body>
</html>