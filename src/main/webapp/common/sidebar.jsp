<aside class="sidebar">
    <div class="brand">
        <span class="logo">店</span>
        <div>
            <strong>店铺记账系统</strong>
            <small>收支 · 库存 · 报表</small>
        </div>
    </div>

    <nav>
        <div class="nav-group-title">工作台</div>
        <a class="nav-item ${pageTitle == '首页' ? 'active' : ''}" href="${ctx}/dashboard">
            <span class="nav-icon">▦</span>首页仪表盘
        </a>
        <a class="nav-item ${pageTitle == '收支管理' ? 'active' : ''}" href="${ctx}/ie?action=list">
            <span class="nav-icon">￥</span>收支管理
        </a>
        <a class="nav-item ${pageTitle == '新增收支' ? 'active' : ''}" href="${ctx}/ie?action=add">
            <span class="nav-icon">＋</span>${me.cashier ? '销售登记' : '收支登记'}
        </a>

        <div class="nav-group-title">库存</div>
        <a class="nav-item ${pageTitle == '库存查询' ? 'active' : ''}" href="${ctx}/stock?action=list">
            <span class="nav-icon">▤</span>库存查询
        </a>
        <c:if test="${me.supervisor}">
            <a class="nav-item ${pageTitle == '出入库操作' ? 'active' : ''}" href="${ctx}/stock?action=inOut">
                <span class="nav-icon">⇅</span>出入库操作
            </a>
        </c:if>
        <a class="nav-item ${pageTitle == '库存流水' ? 'active' : ''}" href="${ctx}/stock?action=records">
            <span class="nav-icon">≡</span>库存流水
        </a>
        <c:if test="${me.supervisor}">
            <a class="nav-item ${pageTitle == '商品档案' ? 'active' : ''}" href="${ctx}/goods?action=list">
                <span class="nav-icon">▣</span>商品档案
            </a>
        </c:if>

        <div class="nav-group-title">统计与提醒</div>
        <c:if test="${me.supervisor}">
            <a class="nav-item ${pageTitle == '报表中心' ? 'active' : ''}" href="${ctx}/report?action=index">
                <span class="nav-icon">▥</span>报表中心
            </a>
            <a class="nav-item ${pageTitle == '提醒中心' ? 'active' : ''}" href="${ctx}/remind?action=list">
                <span class="nav-icon">!</span>提醒中心
            </a>
        </c:if>

        <c:if test="${me.admin}">
            <div class="nav-group-title">系统</div>
            <a class="nav-item ${pageTitle == '用户管理' ? 'active' : ''}" href="${ctx}/user?action=list">
                <span class="nav-icon">☺</span>用户管理
            </a>
            <a class="nav-item ${pageTitle == '系统设置' ? 'active' : ''}" href="${ctx}/setting">
                <span class="nav-icon">⚙</span>系统设置
            </a>
        </c:if>

        <div class="nav-group-title">账号</div>
        <a class="nav-item ${pageTitle == '个人中心' ? 'active' : ''}" href="${ctx}/profile">
            <span class="nav-icon">◎</span>个人中心
        </a>
    </nav>
</aside>
<div class="mobile-mask"></div>
