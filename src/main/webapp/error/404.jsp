<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>404 页面不存在</title>
    <link rel="stylesheet" href="${ctx}/css/style.css">
</head>
<body class="login-body">
<div class="login-card" style="text-align:center">
    <div style="font-size:46px;font-weight:700;color:#2f6df6">404</div>
    <h1 style="margin-top:8px">页面不存在</h1>
    <p class="text-muted">您访问的地址可能已被移除或输入有误。</p>
    <a class="btn btn-primary" style="margin-top:16px;display:inline-flex" href="${ctx}/dashboard">返回首页</a>
</div>
</body>
</html>
