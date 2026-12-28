<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>500 系统异常</title>
    <link rel="stylesheet" href="${ctx}/css/style.css">
</head>
<body class="login-body">
<div class="login-card" style="text-align:center">
    <div style="font-size:46px;font-weight:700;color:#d97706">500</div>
    <h1 style="margin-top:8px">系统处理异常</h1>
    <p class="text-muted">请稍后重试，若持续出现请检查数据库连接或联系管理员。</p>
    <a class="btn btn-primary" style="margin-top:16px;display:inline-flex" href="${ctx}/dashboard">返回首页</a>
</div>
</body>
</html>
