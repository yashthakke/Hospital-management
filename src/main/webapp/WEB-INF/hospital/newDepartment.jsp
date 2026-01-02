<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Department</title>

<style>
    body {
        background: linear-gradient(to right, #74ebd5, #ACB6E5);
        font-family: Arial, sans-serif;
    }
    .container {
        width: 450px;
        margin: 80px auto;
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
    }
    h2 {
        text-align: center;
        color: #2c3e50;
        margin-bottom: 20px;
    }
    label {
        font-weight: bold;
        display: block;
        margin-top: 15px;
    }
    input, select {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
    }
    button {
        width: 100%;
        margin-top: 25px;
        padding: 12px;
        background: #2ecc71;
        border: none;
        color: white;
        font-size: 16px;
        border-radius: 8px;
        cursor: pointer;
    }
    button:hover {
        background: #27ae60;
    }
</style>
</head>

<body>
<div class="container">
    <h2>Create Department</h2>

    <form action="saveDepartment" method="post">

        <label>Department Name</label>
        <input type="text" name="departmentName" required />

        <label>Assign Staff (optional)</label>
        <select name="staffId">
            <option value="">-- Select Staff --</option>
            <c:forEach var="staff" items="${staffList}">
                <option value="${staff.staffId}">
                    ${staff.loginUser.username} - ${staff.loginUser.email}
                </option>
            </c:forEach>
        </select>

        <button type="submit">Create Department</button>
    </form>
</div>

</body>
</html>
s