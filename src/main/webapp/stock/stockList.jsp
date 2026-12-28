<%@ include file="/common/header.jsp" %>

<div class="card">
    <div class="card-title">
        <h3>库存查询</h3>
        <div class="quick-actions">
            <c:if test="${me.supervisor}">
                <a class="btn btn-primary btn-sm" href="${ctx}/stock?action=inOut">出入库操作</a>
            </c:if>
            <a class="btn btn-ghost btn-sm" href="${ctx}/stock?action=records">库存流水</a>
        </div>
    </div>

    <form class="filter-bar" method="get" action="${ctx}/stock">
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
            <label>库存状态</label>
            <select name="lowStock">
                <option value="">全部</option>
                <option value="1" ${lowStock == '1' ? 'selected' : ''}>仅看低库存</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">查询</button>
        <a class="btn btn-ghost" href="${ctx}/stock?action=list">重置</a>
    </form>

    <div class="table-wrap">
        <table class="table">
            <thead>
            <tr>
                <th>商品名称</th>
                <th>分类</th>
                <th>单位</th>
                <th>当前库存</th>
                <th>预警阈值</th>
                <th>库存状态</th>
                <th>库存金额</th>
                <c:if test="${me.supervisor}">
                    <th>操作</th>
                </c:if>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${goodsList}" var="g">
                <tr>
                    <td>${fn:escapeXml(g.name)}</td>
                    <td>${fn:escapeXml(g.category)}</td>
                    <td>${fn:escapeXml(g.unit)}</td>
                    <td class="num">${g.stockNum}</td>
                    <td class="num">${g.warnNum}</td>
                    <td>
                        <c:choose>
                            <c:when test="${g.stockNum <= 0}"><span class="tag danger">缺货</span></c:when>
                            <c:when test="${g.lowStock}"><span class="tag warn">库存偏低</span></c:when>
                            <c:otherwise><span class="tag success">库存充足</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="num">￥<fmt:formatNumber value="${g.stockValue}" pattern="#,##0.00"/></td>
                    <c:if test="${me.supervisor}">
                        <td>
                            <a class="btn btn-ghost btn-sm"
                               href="${ctx}/stock?action=inOut&type=in&goodsId=${g.id}">入库</a>
                            <a class="btn btn-ghost btn-sm"
                               href="${ctx}/stock?action=inOut&type=out&goodsId=${g.id}">出库</a>
                        </td>
                    </c:if>
                </tr>
            </c:forEach>
            <c:if test="${empty goodsList}">
                <tr>
                    <td colspan="8" class="empty">暂无库存数据</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <%@ include file="/common/pagination.jsp" %>
</div>

<%@ include file="/common/footer.jsp" %>
