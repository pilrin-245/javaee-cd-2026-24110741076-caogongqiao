<%@ include file="/common/header.jsp" %>

<div class="card" style="max-width:720px">
    <div class="card-title">
        <h3>新增账号</h3>
        <a class="sub" href="${ctx}/user?action=list">返回用户列表</a>
    </div>

    <div class="alert success">管理员可新增店长或收银员账号；管理员账号为系统内置，不允许新增或禁用。</div>

    <form method="post" action="${ctx}/user" autocomplete="off">
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="_token" value="${formToken}">

        <div class="form-grid">
            <div class="field">
                <label>登录账号 *</label>
                <input type="text" name="username" required minlength="3" maxlength="50" placeholder="至少 3 个字符">
            </div>
            <div class="field">
                <label>初始密码 *</label>
                <input type="text" name="password" required minlength="6" value="123456">
                <span class="hint-text">至少 6 位，建议首次登录后修改</span>
            </div>
            <div class="field">
                <label>姓名 *</label>
                <input type="text" name="name" required maxlength="50" placeholder="真实姓名">
            </div>
            <div class="field">
                <label>角色 *</label>
                <select name="role" required>
                    <option value="cashier">收银员</option>
                    <option value="manager">店长</option>
                </select>
            </div>
            <div class="field">
                <label>手机号</label>
                <input type="text" name="phone" maxlength="20" placeholder="选填">
            </div>
        </div>

        <div class="form-actions">
            <a class="btn btn-ghost" href="${ctx}/user?action=list">取消</a>
            <button type="submit" class="btn btn-primary">创建账号</button>
        </div>
    </form>
</div>

<%@ include file="/common/footer.jsp" %>
