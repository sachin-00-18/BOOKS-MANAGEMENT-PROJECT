<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Search</title>

<style>

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #667eea, #764ba2);
    }

    .card {
        background: #ffffff;
        width: 380px;
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        animation: fadeIn 0.8s ease-in-out;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .card h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #444;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        font-weight: 600;
        margin-bottom: 6px;
        display: block;
        color: #555;
    }

    .form-group input {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: 1px solid #ddd;
        font-size: 14px;
        transition: 0.3s;
    }

    .form-group input:focus {
        border-color: #667eea;
        box-shadow: 0 0 8px rgba(102, 126, 234, 0.4);
        outline: none;
    }

    .btn {
        width: 100%;
        padding: 12px;
        background: linear-gradient(135deg, #667eea, #764ba2);
        border: none;
        border-radius: 8px;
        color: white;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 15px rgba(0,0,0,0.2);
    }

    .result-box {
        margin-top: 25px;
        padding: 15px;
        background-color: #f8f9fc;
        border-radius: 10px;
        border-left: 5px solid #667eea;
    }

    .result-box p {
        margin: 6px 0;
        font-size: 14px;
        color: #444;
    }

    .no-result {
        margin-top: 20px;
        color: red;
        text-align: center;
        font-weight: 500;
    }
    
    .top-action {
    text-align: right;
    margin-bottom: 15px;
}

.add-btn {
    text-decoration: none;
    padding: 8px 14px;
    font-size: 13px;
    font-weight: 600;
    border-radius: 20px;
    background: linear-gradient(135deg, #1cc88a, #17a673);
    color: white;
    transition: 0.3s ease;
    box-shadow: 0 5px 10px rgba(0,0,0,0.15);
}

.add-btn:hover {
    background: linear-gradient(135deg, #17a673, #13855c);
    transform: translateY(-2px);
    box-shadow: 0 8px 15px rgba(0,0,0,0.2);
}

</style>

</head>

<body>

<div class="card">
    <h2>📚 Search Book</h2>

    <form action="search" method="get">
    
<div class="top-action">
    <a href="addbook.jsp" class="add-btn">+ Add New Book</a>
</div>        <div class="form-group">
            <label>Book ID</label>
            <input type="number" name="bookId" placeholder="Enter Book ID" required>
        </div>

        <input type="submit" value="Search Book" class="btn">
  
  
      
 <!-- Show message only when book is null -->
<core:if test="${book == null && not empty msg}">
    <div class="no-result">
        ${msg}
    </div>
</core:if>

<!-- Show result only when book exists -->
<core:if test="${book != null}">
    <div class="result-box">
        <p><strong>Book ID:</strong> ${book.id}</p>
        <p><strong>Book Name:</strong> ${book.name}</p>
        <p><strong>Book Price:</strong> ₹ ${book.price}</p>
        <p><strong>Book Quantity:</strong> ${book.qty}</p>
    </div>
</core:if>

       
  
    </form>



</div>

</body>
</html>