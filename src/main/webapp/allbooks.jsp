<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Books</title>

<script>
function deleteConfirm() {
    return confirm("Are you sure you want to delete?");
}
</script>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
    padding: 40px;
}

.container {
    width: 90%;
    margin: auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.25);
    animation: fadeIn 0.5s ease-in-out;
}

@keyframes fadeIn {
    from {opacity: 0; transform: translateY(20px);}
    to {opacity: 1; transform: translateY(0);}
}

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
}

.header h2 {
    color: #333;
}

.add-btn {
    padding: 10px 18px;
    background: #28a745;
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    transition: 0.3s;
}

.add-btn:hover {
    background: #218838;
    transform: scale(1.05);
}

/* Search Bar */
.search-box {
    display: flex;
    gap: 10px;
    margin-bottom: 20px;
}

.search-box input {
    flex: 1;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #ccc;
}

.search-box input:focus {
    border-color: #764ba2;
    outline: none;
    box-shadow: 0 0 8px rgba(118,75,162,0.4);
}

.search-box button {
    padding: 10px 15px;
    border: none;
    border-radius: 8px;
    background: #764ba2;
    color: white;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.search-box button:hover {
    background: #5a3e91;
}

/* Message Box */
.message {
    background: #ffe6e6;
    color: #cc0000;
    padding: 10px;
    border-radius: 8px;
    margin-bottom: 15px;
    text-align: center;
    font-weight: 600;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #764ba2;
    color: white;
    padding: 12px;
    text-transform: uppercase;
}

td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #eee;
}

tr:nth-child(even) {
    background: #f9f9f9;
}

tr:hover {
    background: #f1f1f1;
}

/* Buttons */
.btn-edit {
    text-decoration: none;
    color: white;
    background: #17a2b8;
    padding: 6px 12px;
    border-radius: 6px;
    margin-right: 5px;
    transition: 0.3s;
}

.btn-edit:hover {
    background: #138496;
}

.btn-delete {
    text-decoration: none;
    color: white;
    background: #dc3545;
    padding: 6px 12px;
    border-radius: 6px;
    transition: 0.3s;
}

.btn-delete:hover {
    background: #bd2130;
}

</style>
</head>

<body>

<div class="container">

    <div class="header">
        <h2>📚 Book Management</h2>
        <a href="addbook.jsp" class="add-btn">+ Add Book</a>
    </div>

    <!-- Search -->
    <form action="searchbookbyid" method="get" class="search-box">
        <input type="number" name="id" placeholder="Search Book By ID">
        <button type="submit">Search</button>
    </form>

    <!-- Show message only if not found -->
    <c:if test="${msg != null}">
        <div class="message">${msg}</div>
    </c:if>

    <!-- Table -->
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Action</th>
        </tr>

        <c:forEach var="book" items="${books}">
            <tr>
                <td>${book.id}</td>
                <td>${book.name}</td>
                <td>₹ ${book.price}</td>
                <td>${book.qty}</td>
                <td>
                    <a class="btn-edit" href="edit?id=${book.id}">Edit</a>
                    <a class="btn-delete" href="delete?id=${book.id}"
                       onclick="return deleteConfirm()">Delete</a>
                </td>
            </tr>
        </c:forEach>

    </table>

</div>

</body>
</html>