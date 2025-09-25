<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>学生信息管理系统</title>
    <link href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/4.5.3/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to bottom left, #f6c88a, white); /* 从右上角到左下角的橙色渐变 */
            font-family: Arial, sans-serif;
            margin: 0;
        }
        .navbar {
            background-color: #f6af66; /* 橙色背景 */
            padding: 10px 0;
            border-radius: 8px; /* 导航栏圆角 */
        }
        .navbar-brand {
            color: black; /* 导航栏标题黑色 */
        }
        .navbar-nav .nav-link {
            color: black; /* 导航栏链接黑色 */
        }
        .search-box, .table-container {
            background: #FFB74D; /* 搜索框和表格容器橙色背景 */
            padding: 20px;
            margin: 20px 0;
            border: 1px solid #FFB74D; /* 橙色边框 */
            border-radius: 8px; /* 圆角 */
        }
        .table {
            background: #fff; /* 表格白色背景 */
            margin: 0;
            border-radius: 8px; /* 表格圆角 */
        }
        .table thead th {
            background-color: #FFB74D; /* 表头橙色背景 */
            color: white; /* 表头文字白色 */
            border: none;
        }
        .btn-primary {
            background-color: #FFCC99; /* 浅橙色按钮 */
            border-color: #FFCC99;
        }

        .btn-light {
            color: #FFB74D; /* 橙色字体 */
            border-color: #FFB74D; /* 橙色边框 */
            background-color: #fff; /* 白色背景 */
        }
        .btn-light:hover {
            background-color: #FFB74D; /* 鼠标悬停时橙色背景 */
            color: white; /* 鼠标悬停时白色字体 */
        }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand mx-auto" href="#">学生信息管理系统</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item">
                    <a class="nav-link" href="#">欢迎, ${sessionScope.username}</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/logout">退出登录</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="container">
        <div class="search-box">
            <form action="${pageContext.request.contextPath}/student/search" method="get" class="row">
                <div class="col-md-4">
                    <input type="text" name="name" class="form-control" placeholder="姓名" value="${param.name}">
                </div>
                <div class="col-md-4">
                    <input type="text" name="phone" class="form-control" placeholder="手机号" value="${param.phone}">
                </div>
                <div class="col-md-4">
                    <select name="gender" class="form-control">
                        <option value="">选择性别</option>
                        <option value="M" ${param.gender == 'M' ? 'selected' : ''}>男</option>
                        <option value="F" ${param.gender == 'F' ? 'selected' : ''}>女</option>
                    </select>
                </div>
                <div class="col-md-12 text-center mt-2">
                    <button type="submit" class="btn btn-primary">搜索</button>
                    <a href="${pageContext.request.contextPath}/student/list"
                       class="btn btn-primary">重置</a>
                    <a href="${pageContext.request.contextPath}/student/form" class="btn btn-primary">添加学生</a>
                </div>
            </form>
        </div>
    <div class="table-container">
        <table class="table">
            <thead>
            <tr>
                <th>学号</th>
                <th>姓名</th>
                <th>性别</th>
                <th>年龄</th>
                <th>电话</th>
                <th>年级</th>
                <th>班级</th>
                <th>入学日期</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${students}" var="emp">
                <tr>
                    <td>${emp.uid}</td>
                    <td>${emp.name}</td>
                    <td>${emp.gender == 'M' ? '男' : '女'}</td>
                    <td>${emp.age}</td>
                    <td>${emp.phone}</td>
                    <td>${emp.grade}</td>
                    <td>${emp.classname}</td>
                    <td>${emp.hireDate}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/student/form?id=${emp.id}"
                           class="btn btn-sm btn-light">编辑</a>
                        <a href="${pageContext.request.contextPath}/student/delete/${emp.id}"
                           class="btn btn-sm btn-light" onclick="return confirm('确定要删除该学生吗？')">删除</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</div>
</body>
</html>