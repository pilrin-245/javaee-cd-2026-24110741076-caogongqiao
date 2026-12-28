<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>403 无权访问</title>
    <link rel="stylesheet" href="${ctx}/css/style.css">
</head>
<body class="login-body">
<div class="login-card" style="text-align:center">
    <div style="font-size:46px;font-weight:700;color:#dc2626">403</div>
    <h1 style="margin-top:8px">无权访问该功能</h1>
    <p class="text-muted"><c:out value="${empty denyMessage ? '当前账号角色没有访问权限，请联系管理员。' : denyMessage}"/></p>
    <a class="btn btn-primary" style="margin-top:16px;display:inline-flex" href="${ctx}/dashboard">返回首页</a>
</div>
</body>
</html>
