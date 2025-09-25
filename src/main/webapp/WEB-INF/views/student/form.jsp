<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>${student == null ? '添加' : '编辑'}学生</title>
    <link href="https://cdn.bootcdn.net/ajax/libs/twitter-bootstrap/4.5.3/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to bottom left, #f6c88a, white); /* 从右上角到左下角的橙色渐变 */
            font-family: Arial, sans-serif;
            margin: 0;
            display: flex;
            justify-content: center; /* 水平居中 */
            align-items: center; /* 垂直居中 */
            min-height: 100vh; /* 视口高度 */
        }

        .container {
            width: 100%;
            max-width: 600px; /* 限制最大宽度 */
            padding: 20px;
            background-color: #fff; /* 容器白色背景 */
            border-radius: 8px; /* 容器圆角 */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* 容器阴影 */
        }

        .card {
            border: none; /* 去除卡片边框 */
        }

        .card-header {
            background-color: #f6af66; /* 卡片头部橙色背景 */
            color: white; /* 卡片头部文字白色 */
        }

        .btn-primary {
            background-color: #FFCC99; /* 浅橙色按钮 */
            border-color: #FFCC99;
        }

        .btn-secondary {
            background-color: #FFCC99; /* 修改返回按钮为浅橙色 */
            border-color: #FFCC99;
            color: white; /* 修改返回按钮文字颜色 */
        }
    </style>
</head>
<body class="container mt-3">
<div class="card">
    <div class="card-header">
        <h3>${student == null ? '添加' : '编辑'}学生</h3>
    </div>
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/student/save" method="post">
            <input type="hidden" name="id" value="${student.id}">

            <div class="form-group">
                <label>学号</label>
                <input type="number" class="form-control" name="uid" value="${student.uid}" required>
            </div>
            <div class="form-group">
                <label>姓名</label>
                <input type="text" class="form-control" name="name" value="${student.name}" required>
            </div>

            <div class="form-group">
                <label>性别</label>
                <select class="form-control" name="gender" required>
                    <option value="M" ${student.gender == 'M' ? 'selected' : ''}>男</option>
                    <option value="F" ${student.gender == 'F' ? 'selected' : ''}>女</option>
                </select>
            </div>

            <div class="form-group">
                <label>年龄</label>
                <input type="number" class="form-control" name="age" value="${student.age}" required>
            </div>

            <div class="form-group">
                <label>电话</label>
                <input type="number" class="form-control" name="phone" value="${student.phone}">
            </div>

            <div class="form-group">
                <label>年级</label>
                <input type="text" class="form-control" name="grade" value="${student.grade}" required>
            </div>

            <div class="form-group">
                <label>班级</label>
                <input type="text" class="form-control" name="classname" value="${student.classname}" required>
            </div>

            <div class="form-group">
                <label>入学日期</label>
                <input type="date" class="form-control" name="hireDate"
                       value="${student.hireDate == null ? '' : student.hireDate}" required>
            </div>

            <div class="form-group text-center"> <!-- 居中按钮 -->
                <button type="submit" class="btn btn-primary">保存</button>
                <a href="${pageContext.request.contextPath}/student/list" class="btn btn-secondary">返回</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>