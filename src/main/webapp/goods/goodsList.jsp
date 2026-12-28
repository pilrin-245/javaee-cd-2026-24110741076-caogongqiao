<%@ include file="/common/header.jsp" %>

<div class="card">
    <div class="card-title">
        <h3>商品档案</h3>
        <c:if test="${me.supervisor}">
            <a class="btn btn-primary btn-sm" href="${ctx}/goods?action=add">＋ 新增商品</a>
        </c:if>
    </div>

    <form class="filter-bar" method="get" action="${ctx}/goods">
        <input type="hidden" name="action" value="list">
        <div class="field">
            <label>关键词</label>
            <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="商品名称 / 分类">
        </div>
        <div class="field">
            <label>分类</label>
            <select name="category">
                <option value="">全部分类</option>
                <c:forEach items="${categories}" var="cat">
                    <option value="${fn:escapeXml(cat)}" ${category == cat ? 'selected' : ''}>${fn:escapeXml(cat)}</option>
                </c:forEach>
            </select>
        </div>
        <div class="field">
            <label>状态</label>
            <select name="status">
                <option value="">全部</option>
                <option value="1" ${status == '1' ? 'selected' : ''}>在售</option>
                <option value="0" ${status == '0' ? 'selected' : ''}>停用</option>
            </select>
        </div>
        <div class="field">
            <label>库存</label>
            <select name="lowStock">
                <option value="">全部</option>
                <option value="1" ${lowStock == '1' ? 'selected' : ''}>仅看低库存</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">查询</button>
        <a class="btn btn-ghost" href="${ctx}/goods?action=list">重置</a>
    </form>

    <div class="table-wrap">
        <table class="table">
            <thead>
            <tr>
                <th>商品名称</th>
                <th>分类</th>
                <th>单位</th>
                <th>售价</th>
                <th>成本价</th>
                <th>当前库存</th>
                <th>预警阈值</th>
                <th>库存金额</th>
                <th>状态</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${goodsList}" var="g">
                <tr>
                    <td>${fn:escapeXml(g.name)}</td>
                    <td>${fn:escapeXml(g.category)}</td>
                    <td>${fn:escapeXml(g.unit)}</td>
                    <td class="num">￥<fmt:formatNumber value="${g.price}" pattern="#,##0.00"/></td>
                    <td class="num text-muted">￥<fmt:formatNumber value="${g.costPrice}" pattern="#,##0.00"/></td>
                    <td class="num">
                        <span class="${g.lowStock ? 'tag danger' : ''}">${g.stockNum}</span>
                    </td>
                    <td class="num">${g.warnNum}</td>
                    <td class="num">￥<fmt:formatNumber value="${g.stockValue}" pattern="#,##0.00"/></td>
                    <td><span class="tag ${g.status == 1 ? 'success' : 'muted'}">${g.statusText}</span></td>
                    <td>
                        <c:if test="${me.supervisor}">
                            <a class="btn btn-ghost btn-sm" href="${ctx}/goods?action=edit&id=${g.id}">编辑</a>
                            <form class="inline-form" method="post" action="${ctx}/goods">
                                <input type="hidden" name="action" value="warn">
                                <input type="hidden" name="id" value="${g.id}">
                                <input type="number" name="warnNum" min="0" value="${g.warnNum}"
                                       style="width:62px;height:26px;border:1px solid #e6eaf2;border-radius:6px;padding:0 6px">
                                <button type="submit" class="btn btn-ghost btn-sm">保存阈值</button>
                            </form>
                            <form class="inline-form" method="post" action="${ctx}/goods">
                                <input type="hidden" name="action" value="toggle">
                                <input type="hidden" name="id" value="${g.id}">
                                <button type="submit" class="btn btn-ghost btn-sm"
                                        data-confirm="确认${g.status == 1 ? '停用' : '启用'}该商品？">${g.status == 1 ? '停用' : '启用'}</button>
                            </form>
                        </c:if>
                        <c:if test="${not me.supervisor}">
                            <span class="text-muted">—</span>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty goodsList}">
                <tr>
                    <td colspan="10" class="empty">暂无商品数据</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <%@ include file="/common/pagination.jsp" %>
</div>

<%@ include file="/common/footer.jsp" %>
