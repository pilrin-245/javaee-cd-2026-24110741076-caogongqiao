<%@ include file="/common/header.jsp" %>

<div class="stat-grid">
    <div class="stat-card">
        <div class="label">低库存商品</div>
        <div class="value" style="color:${lowStockCount > 0 ? '#d97706' : '#16a34a'}">${lowStockCount}</div>
        <div class="hint">库存 ≤ 预警阈值</div>
    </div>
    <div class="stat-card">
        <div class="label">待审核单据</div>
        <div class="value" style="color:${pendingCount > 0 ? '#dc2626' : '#16a34a'}">${pendingCount}</div>
        <div class="hint">销售单需店长审核</div>
    </div>
</div>

<div class="card">
    <div class="card-title">
        <h3>低库存提醒</h3>
        <a class="sub" href="${ctx}/goods?action=list&lowStock=1">去补货 / 调整阈值 →</a>
    </div>
    <div class="table-wrap">
        <table class="table">
            <thead>
            <tr>
                <th>商品名称</th>
                <th>分类</th>
                <th>当前库存</th>
                <th>预警阈值</th>
                <th>缺口</th>
                <th>库存状态</th>
                <c:if test="${me.supervisor}">
                    <th>操作</th>
                </c:if>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${lowStockGoods}" var="g">
                <tr>
                    <td>${fn:escapeXml(g.name)}</td>
                    <td>${fn:escapeXml(g.category)}</td>
                    <td class="num">${g.stockNum} ${fn:escapeXml(g.unit)}</td>
                    <td class="num">${g.warnNum} ${fn:escapeXml(g.unit)}</td>
                    <td class="num">${g.warnNum - g.stockNum}</td>
                    <td>
                        <span class="tag ${g.stockNum <= 0 ? 'danger' : 'warn'}">${g.stockNum <= 0 ? '缺货' : '偏低'}</span>
                    </td>
                    <c:if test="${me.supervisor}">
                        <td>
                            <a class="btn btn-primary btn-sm"
                               href="${ctx}/stock?action=inOut&type=in&goodsId=${g.id}">立即入库</a>
                        </td>
                    </c:if>
                </tr>
            </c:forEach>
            <c:if test="${empty lowStockGoods}">
                <tr>
                    <td colspan="7" class="empty">库存充足，暂无预警</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="card">
    <div class="card-title">
        <h3>待审核单据</h3>
        <span class="sub">驳回后自动回滚库存</span>
    </div>
    <div class="table-wrap">
        <table class="table">
            <thead>
            <tr>
                <th>单据编号</th>
                <th>类型</th>
                <th>商品 / 数量</th>
                <th>金额</th>
                <th>经办人</th>
                <th>提交时间</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${pendingList}" var="ie">
                <tr>
                    <td class="text-muted">${fn:escapeXml(ie.orderNo)}</td>
                    <td><span class="tag ${ie.income ? 'success' : 'danger'}">${ie.typeName}</span></td>
                    <td>${fn:escapeXml(ie.goodsName)} × ${ie.quantity}</td>
                    <td class="num money-in">￥<fmt:formatNumber value="${ie.money}" pattern="#,##0.00"/></td>
                    <td>${fn:escapeXml(ie.userName)}</td>
                    <td class="text-muted"><fmt:formatDate value="${ie.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td>
                        <form class="inline-form" method="post" action="${ctx}/ie">
                            <input type="hidden" name="action" value="approve">
                            <input type="hidden" name="id" value="${ie.id}">
                            <input type="hidden" name="from" value="remind">
                            <button type="submit" class="btn btn-success btn-sm" data-confirm="确认审核通过？">通过</button>
                        </form>
                        <form class="inline-form" method="post" action="${ctx}/ie">
                            <input type="hidden" name="action" value="reject">
                            <input type="hidden" name="id" value="${ie.id}">
                            <input type="hidden" name="from" value="remind">
                            <input type="text" name="reason" placeholder="驳回原因"
                                   style="width:100px;height:28px;border:1px solid #e6eaf2;border-radius:6px;padding:0 8px">
                            <button type="submit" class="btn btn-danger btn-sm" data-confirm="驳回后将回滚库存，确认？">驳回</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty pendingList}">
                <tr>
                    <td colspan="7" class="empty">暂无待审核单据</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/common/footer.jsp" %>
