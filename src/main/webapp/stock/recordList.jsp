<%@ include file="/common/header.jsp" %>

<div class="card">
    <div class="card-title">
        <h3>库存流水</h3>
        <div class="quick-actions">
            <c:if test="${me.supervisor}">
                <a class="btn btn-primary btn-sm" href="${ctx}/stock?action=inOut">出入库操作</a>
            </c:if>
            <a class="btn btn-ghost btn-sm" href="${ctx}/stock?action=list">库存查询</a>
        </div>
    </div>

    <form class="filter-bar" method="get" action="${ctx}/stock">
        <input type="hidden" name="action" value="records">
        <div class="field">
            <label>商品</label>
            <select name="goodsId">
                <option value="">全部商品</option>
                <c:forEach items="${goodsList}" var="g">
                    <option value="${g.id}" ${goodsId == g.id ? 'selected' : ''}>${fn:escapeXml(g.name)}</option>
                </c:forEach>
            </select>
        </div>
        <div class="field">
            <label>类型</label>
            <select name="inOutType">
                <option value="">全部</option>
                <option value="in" ${inOutType == 'in' ? 'selected' : ''}>入库</option>
                <option value="out" ${inOutType == 'out' ? 'selected' : ''}>出库</option>
            </select>
        </div>
        <div class="field">
            <label>关键词</label>
            <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="商品 / 备注">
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
        <a class="btn btn-ghost" href="${ctx}/stock?action=records">重置</a>
    </form>

    <div class="table-wrap">
        <table class="table">
            <thead>
            <tr>
                <th>时间</th>
                <th>商品</th>
                <th>类型</th>
                <th>来源</th>
                <th>变动数量</th>
                <th>操作人</th>
                <th>备注</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${records}" var="r">
                <tr>
                    <td class="text-muted"><fmt:formatDate value="${r.operateTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td>${fn:escapeXml(r.goodsName)}</td>
                    <td><span class="tag ${r.in ? 'success' : 'danger'}">${r.inOutName}</span></td>
                    <td>${r.sourceName}</td>
                    <td class="num ${r.in ? 'money-in' : 'money-out'}">
                        ${r.in ? '+' : '-'}${r.changeNum} ${fn:escapeXml(r.goodsUnit)}
                    </td>
                    <td>${fn:escapeXml(r.operatorName)}</td>
                    <td class="text-muted"><c:out value="${r.remark}"/></td>
                </tr>
            </c:forEach>
            <c:if test="${empty records}">
                <tr>
                    <td colspan="7" class="empty">暂无库存流水</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

    <%@ include file="/common/pagination.jsp" %>
</div>

<%@ include file="/common/footer.jsp" %>
