
<%@ page import="com.jsp.entity.Student" %>
<%@ page import="java.util.List" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>

<style>

/* Body */
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: linear-gradient(135deg, #e0f2fe, #f8fafc);
    margin: 0;
    padding: 40px 20px;
}

/* Heading */
h2 {
    text-align: center;
    color: #1e3a8a;
    font-size: 30px;
    margin-bottom: 35px;
    text-transform: uppercase;
    letter-spacing: 2px;
}

/* Table */
table {
    width: 90%;
    margin: auto;
    border-collapse: collapse;
    background-color: white;
    box-shadow: 0 8px 25px rgba(0,0,0,0.12);
    border-radius: 10px;
    overflow: hidden;
}

/* Table Header */
th {
    background: linear-gradient(90deg, #2563eb, #1d4ed8);
    color: white;
    padding: 16px;
    font-size: 16px;
    text-transform: uppercase;
}

/* Table Data */
td {
    padding: 15px;
    text-align: center;
    border-bottom: 1px solid #e5e7eb;
    color: #374151;
    font-size: 15px;
}

/* Row Hover */
tr:hover {
    background-color: #eff6ff;
    transition: 0.3s;
}

/* Edit Button */
a.edit {
    background-color: #16a34a;
    color: white;
    padding: 8px 18px;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
    display: inline-block;
}

a.edit:hover {
    background-color: #15803d;
}

/* Delete Button */
a.delete {
    background-color: #dc2626;
    color: white;
    padding: 8px 18px;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
    display: inline-block;
}

a.delete:hover {
    background-color: #b91c1c;
}

/* Add Student Button */
a.add {
    display: block;
    width: 180px;
    margin: 35px auto;
    padding: 14px;
    text-align: center;
    background: linear-gradient(90deg, #2563eb, #1d4ed8);
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    font-size: 16px;
}

a.add:hover {
    background: #1e40af;
}

/* Responsive Design */
@media (max-width: 600px) {
    table {
        width: 100%;
        font-size: 12px;
    }

    th, td {
        padding: 9px 5px;
    }

    a.edit, a.delete {
        padding: 6px 8px;
        font-size: 12px;
    }
}

</style>
</head>

<body>

<h2>Student Management System</h2>

<table border="1">

    <tr>
        <th>ID</th>
        <th>NAME</th>
        <th>FEES</th>
        <th>COURSE</th>
        <th colspan="2">ACTION</th>
    </tr>

    <%
    List<Student> plist =
        (List<Student>) request.getAttribute("p");

    if (plist != null && !plist.isEmpty()) {

        for (Student pr : plist) {
    %>

    <tr>
        <td><%= pr.getId() %></td>
        <td><%= pr.getName() %></td>
        <td><%= pr.getFees() %></td>
        <td><%= pr.getCourse() %></td>

        <td>
            <a class="edit"
               href="edit/<%= pr.getId() %>">Edit</a>
        </td>

        <td>
            <a class="delete"
               href="delete/<%= pr.getId() %>"
               onclick="return confirm('Are you sure you want to delete this student?')">
               Delete
            </a>
        </td>
    </tr>

    <%
        }

    } else {
    %>

    <tr>
        <td colspan="6">No Student Records Found!</td>
    </tr>

    <%
    }
    %>

</table>

<a href="ins" class="add">+ Add New Student</a>

</body>
</html>
