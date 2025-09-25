<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>登录 - 学生信息管理系统</title>
    <link href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/4.5.3/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to bottom right, #FFB74D, white); /* 对角线渐变，从左上角到右下角 */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            font-family: Arial, sans-serif;
        }
        .login-container {
            width: 400px;
            padding: 40px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            text-align: center;
        }
        .login-container h4 {
            margin-bottom: 30px;
            color: #333;
        }
        .login-container .form-group {
            margin-bottom: 20px;
        }
        .login-container .form-control {
            border-radius: 4px;
            box-shadow: inset 0 1px 1px rgba(0,0,0,.075);
        }
        .login-container button {
            background-color: #ffcc33; /* 按钮颜色 */
            border: none;
            border-radius: 4px;
            padding: 10px 20px;
            font-size: 16px;
            color: white;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .login-container button:hover {
            background-color: #ffb347; /* 按钮悬停颜色 */
        }
        .alert {
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid transparent;
            border-radius: 0.25rem;
            color: #721c24;
            background-color: #f8d7da;
            border-color: #f5c6cb;
        }
    </style>
</head>
<body class="bg-light">
<div class="login-container">
    <h4>学生管理系统</h4>
    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="form-group">
            <input type="text" class="form-control" name="username" placeholder="用户名" required>
        </div>
        <div class="form-group">
            <input type="password" class="form-control" name="password" placeholder="密码" required>
        </div>
        <button type="submit" class="btn btn-block">登录</button>
    </form>
    <c:if test="${param.error != null}">
        <div class="alert alert-danger mt-3">用户名或密码错误</div>
    </c:if>
</div>
</body>
</html>