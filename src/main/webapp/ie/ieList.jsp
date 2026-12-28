<%@ include file="/common/header.jsp" %>

<div class="card">
    <div class="card-title">
        <h3>收支流水 ${me.cashier ? '（仅显示本人经办）' : ''}</h3>
        <div class="quick-actions">
            <a class="btn btn-primary btn-sm" href="${ctx}/ie?action=add&type=income">＋ 销售登记</a>
            <c:if test="${me.supervisor}">
                <a class="btn btn-ghost btn-sm" href="${ctx}/ie?action=add&type=expense">＋ 进货 / 杂费</a>
            </c:if>
        </div>
    </div>

    <form class="filter-bar" method="get" action="${ctx}/ie">
        <input type="hidden" name="action" value="list">
        <div class="field">
            <label>类型</label>
            <select name="type">
                <option value="">全部</option>
                <option value="income" ${type == 'income' ? 'selected' : ''}>收入</option>
                <option value="expense" ${type == 'expense' ? 'selected' : ''}>支出</option>
            </select>
        </div>
        <div class="field">
            <label>状态</label>
            <select name="status">
                <option value="">全部</option>
                <option value="pending" ${status == 'pending' ? 'selected' : ''}>待审核</option>
                <option value="approved" ${status == 'approved' ? 'selected' : ''}>已通过</option>
                <option value="rejected" ${status == 'rejected' ? 'selected' : ''}>已驳回</option>
            </select>
        </div>
        <div class="field">
            <label>关键词</label>
            <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="单据号 / 备注 / 商品">
        </div>
        <div class="field">
            <label>开始日期</label>
            <input type="date" name="startDate" value="${startDate}">
        </div>
        <div class="field">
            <label>结束日期</label>
            <input type="date" name="endDate" value="${endDate}">
        </div>
        <button type="submit" class="btn btn-primary">查询</button>
        <a class="btn btn-ghost" href="${ctx}/ie?action=list">重置</a>
    </form>

    <div class="table-wrap">
        <table class="table">
            <thead>
            <tr>
                <th>单据编号</th>
                <th>类型</th>
                <th>类别</th>
                <th>商品 / 数量</th>
                <th>金额</th>
                <th>经办人</th>
                <th>状态</th>
                <th>审核人</th>
                <th>登记时间</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${records}" var="ie">
                <tr>
                    <td class="text-muted">${fn:escapeXml(ie.orderNo)}</td>
                    <td><span class="tag ${ie.income ? 'success' : 'danger'}">${ie.typeName}</span></td>
                    <td>${fn:escapeXml(ie.category)}</td>
                    <td>
                        <c:if test="${not empty ie.goodsName}">${fn:escapeXml(ie.goodsName)}</c:if>
                        <c:if test="${not empty ie.quantity}"> × ${ie.quantity}</c:if>
                        <c:if test="${empty ie.goodsName}"><span class="text-muted">—</span></c:if>
                    </td>
                    <td class="num ${ie.income ? 'money-in' : 'money-out'}">
                        ${ie.income ? '+' : '-'}￥<fmt:formatNumber value="${ie.money}" pattern="#,##0.00"/>
                    </td>
                    <td>${fn:escapeXml(ie.userName)}</td>
                    <td>
                        <span class="tag ${ie.status == 'approved' ? 'success' : (ie.status == 'rejected' ? 'danger' : 'warn')}">${ie.statusName}</span>
                    </td>
                    <td class="text-muted">${empty ie.auditUserName ? '—' : ie.auditUserName}</td>
                    <td class="text-muted"><fmt:formatDate value="${ie.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td>
                        <c:if test="${me.supervisor and ie.pending}">
                            <form class="inline-form" method="post" action="${ctx}/ie">
                                <input type="hidden" name="action" value="approve">
                                <input type="hidden" name="id" value="${ie.id}">
                                <button type="submit" class="btn btn-success btn-sm"
                                        data-confirm="确认审核通过该单据？">通过</button>
                            </form>
                            <details style="display:inline-block;vertical-align:middle">
                                <summary class="btn btn-danger btn-sm" style="list-style:none">驳回</summary>
                                <form method="post" action="${ctx}/ie" style="margin-top:6px;display:flex;gap:6px">
                                    <input type="hidden" name="action" value="reject">
                                    <input type="hidden" name="id" value="${ie.id}">
                                    <input type="text" name="reason" placeholder="驳回原因"
                                           style="height:30px;border:1px solid #e6eaf2;border-radius:7px;padding:0 8px;width:110px">
                                    <button type="submit" class="btn btn-danger btn-sm"
                                            data-confirm="驳回后将回滚库存，确认？">确定</button>
                                </form>
                            </details>
                        </c:if>
                        <c:if test="${not (me.supervisor and ie.pending)}">
                            <span class="text-muted">—</span>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty records}">
                <tr>
                    <td colspan="10" class="empty">暂无符合条件的收支单据</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <%@ include file="/common/pagination.jsp" %>
</div>

<%@ include file="/common/footer.jsp" %>
