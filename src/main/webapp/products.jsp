<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: vuong
  Date: 8/7/2025
  Time: 12:17 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sản phẩm</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            background-color: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .header {
            margin-bottom: 20px;
        }

        .add-btn {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .add-btn:hover {
            background-color: #0056b3;
        }

        h1 {
            font-size: 28px;
            color: #333;
            margin-bottom: 20px;
        }

        .product-table {
            width: 100%;
            border-collapse: collapse;
            border: 2px solid #ddd;
        }

        .product-table th {
            background-color: #f8f9fa;
            padding: 12px;
            text-align: left;
            border: 1px solid #ddd;
            font-weight: bold;
            color: #555;
        }

        .product-table td {
            padding: 15px 12px;
            border: 1px solid #ddd;
            vertical-align: middle;
        }

        .product-table tr:hover {
            background-color: #f8f9fa;
        }

        .product-image {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 4px;
        }

        .delete-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }

        .delete-btn:hover {
            background-color: #c82333;
        }

        .price {
            font-weight: bold;
            color: #333;
        }

        .stt {
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <a href="add-product.jsp" class="add-btn">
            Thêm mới sản phẩm
        </a>
        <h1>Danh sách sản phẩm</h1>
    </div>

    <table class="product-table">
        <thead>
        <tr>
            <th>STT</th>
            <th>NAME</th>
            <th>DESC</th>
            <th>PRICE</th>
            <th>IMAGE</th>
            <th>ACTIONS</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${products}" var="pro" step="1" varStatus="status">
            <tr>
                <td class="stt">${status.index +1}</td>
                <td>${pro.name}</td>
                <td>${pro.description}</td>
                <td class="price">${pro.price}</td>
                <td>
                    <img src="${pro.image}"
                         alt="${pro.name}" class="product-image">
                </td>
                <td>
                    <button class="delete-btn">🗑</button>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>