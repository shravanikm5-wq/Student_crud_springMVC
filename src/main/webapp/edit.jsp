<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action="../update" method="post">
<input type="hidden" name="id" value="${p.id}">
 Name:<input type="text" name="name" value="${p.name}"><br><br>
Fees:<input type="text" name="fees" value="${p.fees}"><br><br>
Course:<input type="text" name="course" value="${p.course}"><br><br>
<input type="submit"></form>
</body>
</html>