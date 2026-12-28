<%@ include file="/common/header.jsp" %>

<div class="card">
    <div class="card-title">
        <h3>用户管理</h3>
        <a class="btn btn-primary btn-sm" href="${ctx}/user?action=add">＋ 新增店长 / 收银员</a>
    </div>

    <form class="filter-bar" method="get" action="${ctx}/user">
        <input type="hidden" name="action" value="list">
        <div class="field">
            <label>关键词</label>
            <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="账号 / 姓名">
        </div>
        <div class="field">
            <label>角色</label>
            <select name="role">
                <option value="">全部角色</option>
                <option value="admin" ${role == 'admin' ? 'selected' : ''}>管理员</option>
                <option value="manager" ${role == 'manager' ? 'selected' : ''}>店长</option>
                <option value="cashier" ${role == 'cashier' ? 'selected' : ''}>收银员</option>
            </select>
        </div>
        <div class="field">
            <label>状态</label>
            <select name="status">
                <option value="">全部</option>
                <option value="1" ${status == '1' ? 'selected' : ''}>启用</option>
                <option value="0" ${status == '0' ? 'selected' : ''}>禁用</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">查询</button>
        <a class="btn btn-ghost" href="${ctx}/user?action=list">重置</a>
    </form>

    <div class="table-wrap">
        <table class="table">
            <thead>
            <tr>
                <th>ID</th>
                <th>登录账号</th>
                <th>姓名</th>
                <th>角色</th>
                <th>手机号</th>
                <th>状态</th>
                <th>创建时间</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${users}" var="u">
                <tr>
                    <td class="text-muted">${u.id}</td>
                    <td>${fn:escapeXml(u.username)}</td>
                    <td>${fn:escapeXml(u.name)}</td>
                    <td><span class="tag info">${u.roleName}</span></td>
                    <td>${empty u.phone ? '—' : u.phone}</td>
                    <td><span class="tag ${u.status == 1 ? 'success' : 'danger'}">${u.statusText}</span></td>
                    <td class="text-muted"><fmt:formatDate value="${u.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td>
                        <c:if test="${not u.admin}">
                            <form class="inline-form" method="post" action="${ctx}/user">
                                <input type="hidden" name="action" value="toggle">
                                <input type="hidden" name="id" value="${u.id}">
                                <input type="hidden" name="status" value="${u.status == 1 ? 0 : 1}">
                                <button type="submit" class="btn btn-ghost btn-sm"
                                        data-confirm="确认${u.status == 1 ? '禁用' : '启用'}账号 ${fn:escapeXml(u.username)}？">
                                        ${u.status == 1 ? '禁用' : '启用'}
                                </button>
                            </form>
                            <form class="inline-form" method="post" action="${ctx}/user">
                                <input type="hidden" name="action" value="resetPwd">
                                <input type="hidden" name="id" value="${u.id}">
                                <button type="submit" class="btn btn-danger btn-sm"
                                        data-confirm="确认将 ${fn:escapeXml(u.username)} 的密码重置为 123456？">重置密码</button>
                            </form>
                        </c:if>
                        <c:if test="${u.admin}">
                            <span class="text-muted">系统内置</span>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty users}">
                <tr>
                    <td colspan="8" class="empty">暂无用户数据</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <%@ include file="/common/pagination.jsp" %>
</div>

<%@ include file="/common/footer.jsp" %>
