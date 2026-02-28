<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Book</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #1e3c72, #2a5298);
}

.card {
    background: #ffffff;
    width: 450px;
    padding: 40px;
    border-radius: 18px;
    box-shadow: 0 25px 45px rgba(0,0,0,0.25);
    animation: slideUp 0.6s ease-in-out;
}

@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(40px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.card h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

.nav-links {
    display: flex;
    justify-content: space-between;
    margin-bottom: 20px;
}

.nav-links a {
    text-decoration: none;
    padding: 8px 14px;
    border-radius: 6px;
    font-size: 14px;
    font-weight: 600;
    background: #eef2ff;
    color: #2a5298;
    transition: 0.3s;
}

.nav-links a:hover {
    background: #2a5298;
    color: white;
}

.success-msg {
    background: #d4edda;
    color: #155724;
    padding: 10px;
    border-radius: 8px;
    margin-bottom: 15px;
    text-align: center;
    font-weight: 600;
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    font-weight: 600;
    display: block;
    margin-bottom: 6px;
    color: #555;
}

.form-group input {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
    transition: 0.3s;
}

.form-group input:focus {
    border-color: #2a5298;
    box-shadow: 0 0 10px rgba(42,82,152,0.4);
    outline: none;
}

.button-group {
    display: flex;
    gap: 10px;
}

.btn {
    flex: 1;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #1e3c72, #2a5298);
    color: white;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

.btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 10px 18px rgba(0,0,0,0.25);
}

.reset-btn {
    background: #6c757d;
}

.reset-btn:hover {
    background: #5a6268;
}

.back-link {
    text-align: center;
    margin-top: 15px;
}

.back-link a {
    text-decoration: none;
    color: #2a5298;
    font-weight: 600;
}

.back-link a:hover {
    text-decoration: underline;
}

/* Responsive */
@media (max-width: 500px) {
    .card {
        width: 90%;
        padding: 25px;
    }
}

</style>

</head>

<body>

<div class="card">

    <h2>📘 Edit Book</h2>

    <div class="nav-links">
        <a href="/allbooks">📚 All Books</a>
        <a href="/searchbook">🔍 Search Book</a>
    </div>

    <!-- Success Message -->
    <c:if test="${msg!=null}">
        <div class="success-msg">${msg}</div>
    </c:if>

    <form action="editBook" method="post">
    

        <div class="form-group">
            <label>Book ID</label>
            <input type="number" name="id" value="${book.id}" placeholder="Enter Book ID" required readonly="readonly">
        </div>
       

        <div class="form-group">
            <label>Book Name</label>
            <input type="text" name="name" value="${book.name}" placeholder="Enter Book Name" required>
        </div>

        <div class="form-group">
            <label>Book Price</label>
            <input type="number" name="price" value="${book.price}" placeholder="Enter Book Price" required>
        </div>

        <div class="form-group">
            <label>Book Quantity</label>
            <input type="number" name="qty" value="${book.qty}" placeholder="Enter Book Quantity" required>
        </div>

        <div class="button-group">
            <input type="submit" value="Edit Book" class="btn">
            <input type="reset" value="Reset" class="btn reset-btn">
        </div>

    </form>

    <div class="back-link">
        <a href="form.jsp">← Back to Search</a>
    </div>

</div>

</body>
</html>