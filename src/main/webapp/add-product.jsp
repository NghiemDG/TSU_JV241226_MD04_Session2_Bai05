<%--
  Created by IntelliJ IDEA.
  User: dogia
  Date: 8/7/2025
  Time: 5:33 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thêm sản phẩm</title>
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
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }

        .back-btn {
            background-color: #4285f4;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            margin-bottom: 20px;
            display: inline-block;
            text-decoration: none;
        }

        .back-btn:hover {
            background-color: #3367d6;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: normal;
            color: #666;
            font-size: 14px;
        }

        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group input[type="url"],
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            font-family: Arial, sans-serif;
            transition: border-color 0.3s ease;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #4285f4;
        }

        .form-group textarea {
            height: 120px;
            resize: vertical;
        }

        .submit-btn {
            width: 100%;
            background-color: #28a745;
            color: white;
            padding: 15px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .submit-btn:hover {
            background-color: #218838;
        }

        @media (max-width: 768px) {
            .container {
                padding: 20px;
                margin: 10px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <a href="products?action=products" class="back-btn">Quay lại</a>

    <form method="post" action="/products">
        <div class="form-group">
            <label for="product-code">Mã sản phẩm</label>
            <input type="text" id="product-id" name="product-id">
        </div>

        <div class="form-group">
            <label for="product-name">Tên sản phẩm</label>
            <input type="text" id="product-name" name="product-name">
        </div>

        <div class="form-group">
            <label for="product-description">Mô tả sản phẩm</label>
            <textarea id="product-description" name="product-description"></textarea>
        </div>

        <div class="form-group">
            <label for="product-price">Giá sản phẩm</label>
            <input type="number" id="product-price" name="product-price" step="0.01">
        </div>

        <div class="form-group">
            <label for="product-image">Đường dẫn ảnh</label>
            <input type="url" id="product-image" name="product-image">
        </div>
        <input type="hidden" name="action" value="add-product">
        <button type="submit" class="submit-btn">Thêm sản phẩm</button>
    </form>
</div>
</body>
</html>