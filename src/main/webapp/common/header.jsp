<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="me" value="${sessionScope.loginUser}"/>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty pageTitle ? '首页' : pageTitle} - 店铺收支记账与库存管理系统</title>
    <link rel="stylesheet" href="${ctx}/css/style.css">
</head>
<body>
<div class="layout">
    <%@ include file="/common/sidebar.jsp" %>
    <div class="main">
        <header class="topbar">
            <button type="button" class="menu-toggle" aria-label="展开菜单">☰</button>
            <div class="topbar-title">${empty pageTitle ? '首页' : pageTitle}</div>
            <div class="topbar-right">
                <span class="role-badge">${me.roleName}</span>
                <span>${fn:escapeXml(me.name)}</span>
                <a href="${ctx}/profile">个人中心</a>
                <a href="${ctx}/logout" class="text-muted" data-confirm="确认退出登录？">退出</a>
            </div>
        </header>
        <main class="content">
            <c:if test="${not empty param.msg}">
                <div class="alert success"><c:out value="${param.msg}"/></div>
            </c:if>
            <c:if test="${not empty param.err}">
                <div class="alert error"><c:out value="${param.err}"/></div>
            </c:if>
