<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Thêm Sản Phẩm</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2 class="text-center">Thêm Sản Phẩm Mới</h2>
        <form action="/products/add" method="post" class="mt-4" enctype="multipart/form-data">
            <div class="form-group">
                <label for="name">Tên Sản Phẩm:</label>
                <input type="text" class="form-control" id="name" name="name" required>
            </div>
            <div class="form-group">
                <label for="price">Giá:</label>
                <input type="number" class="form-control" id="price" name="price" required min="0">
            </div>
            <div class="form-group">
                <label for="quantity">Số Lượng Tồn Kho:</label>
                <input type="number" class="form-control" id="quantity" name="quantity" required min="0">
            </div>
            <div class="form-group">
                <label for="description">Mô Tả:</label>
                <textarea class="form-control" id="description" name="description" rows="3"></textarea>
            </div>
            <div class="form-group">
                <label for="image">Hình Ảnh:</label>
                <input type="file" class="form-control-file" id="image" name="image">
            </div>
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>
            <button type="submit" class="btn btn-primary btn-block">Thêm Sản Phẩm</button>
        </form>
        <a href="/products" class="btn btn-secondary mt-3">Quay Lại Danh Sách</a>
    </div>
</body>
</html>