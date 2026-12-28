<%@ include file="/common/header.jsp" %>

<div class="card" style="max-width:760px">
    <div class="card-title">
        <h3>系统基础设置</h3>
        <span class="sub">仅管理员可修改</span>
    </div>

    <form method="post" action="${ctx}/setting">
        <input type="hidden" name="_token" value="${formToken}">
        <div class="form-grid">
            <div class="field full">
                <label>店铺名称 *</label>
                <input type="text" name="storeName" required maxlength="50"
                       value="<c:out value='${config.store_name}'/>">
                <span class="hint-text">显示在小票与系统抬头</span>
            </div>
            <div class="field">
                <label>默认库存预警阈值 *</label>
                <input type="number" name="defaultWarnNum" min="0" max="99999" required
                       value="${empty config.default_warn_num ? 10 : config.default_warn_num}">
                <span class="hint-text">新增商品时自动带入，可为单个商品单独调整</span>
            </div>
        </div>
        <div class="form-actions">
            <button type="submit" class="btn btn-primary">保存配置</button>
        </div>
    </form>
</div>

<div class="card" style="max-width:760px">
    <div class="card-title">
        <h3>运行环境</h3>
    </div>
    <ul class="list-clean">
        <li><span class="text-muted" style="width:100px">技术架构</span><span class="grow">Servlet + JSP + MySQL + MVC</span></li>
        <li><span class="text-muted" style="width:100px">连接池</span><span class="grow">Alibaba Druid</span></li>
        <li><span class="text-muted" style="width:100px">运行容器</span><span class="grow">Tomcat 9（Servlet 4.0）</span></li>
        <li><span class="text-muted" style="width:100px">数据库</span><span class="grow">MySQL / store_db</span></li>
        <li><span class="text-muted" style="width:100px">安全策略</span><span class="grow">MD5 密码 + Session 鉴权 + 角色过滤器 + 表单令牌</span></li>
    </ul>
</div>

<%@ include file="/common/footer.jsp" %>
