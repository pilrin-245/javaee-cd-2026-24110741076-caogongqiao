<%@ include file="/common/header.jsp" %>

<div class="tabs">
    <a class="${reportType == 'daily' ? 'active' : ''}" href="${ctx}/report?action=daily">日营收报表</a>
    <a class="${reportType == 'monthly' ? 'active' : ''}" href="${ctx}/report?action=monthly">月营收报表</a>
    <a class="${reportType == 'goods' ? 'active' : ''}" href="${ctx}/report?action=goods">商品销量报表</a>
    <a class="${reportType == 'ledger' ? 'active' : ''}" href="${ctx}/report?action=ledger">库存台账</a>
</div>

<c:if test="${not empty error}">
    <div class="alert error"><c:out value="${error}"/></div>
</c:if>

<div class="card">
    <div class="card-title">
        <h3>
            <c:choose>
                <c:when test="${reportType == 'daily'}">日营收报表</c:when>
                <c:when test="${reportType == 'monthly'}">月营收报表</c:when>
                <c:when test="${reportType == 'goods'}">商品销量报表</c:when>
                <c:otherwise>库存台账报表</c:otherwise>
            </c:choose>
        </h3>
        <span class="sub">仅统计「已通过」的单据</span>
    </div>

    <c:choose>
        <c:when test="${reportType == 'monthly'}">
            <form class="filter-bar" method="get" action="${ctx}/report">
                <input type="hidden" name="action" value="monthly">
                <div class="field">
                    <label>结束月份</label>
                    <input type="month" name="month" value="${month}">
                    <span class="hint-text">默认最近 6 个月</span>
                </div>
                <button type="submit" class="btn btn-primary">查询</button>
            </form>
        </c:when>
        <c:when test="${reportType == 'ledger'}">
            <form class="filter-bar" method="get" action="${ctx}/report">
                <input type="hidden" name="action" value="ledger">
                <div class="field">
                    <label>商品关键词</label>
                    <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="商品名称 / 分类">
                </div>
                <div class="field">
                    <label>库存范围</label>
                    <select name="lowStock">
                        <option value="">全部商品</option>
                        <option value="1" ${lowStock == '1' ? 'selected' : ''}>仅看低库存</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary">查询</button>
            </form>
        </c:when>
        <c:otherwise>
            <form class="filter-bar" method="get" action="${ctx}/report">
                <input type="hidden" name="action" value="${reportType}">
                <div class="field">
                    <label>开始日期</label>
                    <input type="date" name="startDate" value="${startDate}">
                </div>
                <div class="field">
                    <label>结束日期</label>
                    <input type="date" name="endDate" value="${endDate}">
                </div>
                <button type="submit" class="btn btn-primary">查询</button>
            </form>
        </c:otherwise>
    </c:choose>

    <c:url var="exportUrl" value="/report">
        <c:param name="action" value="export"/>
        <c:param name="type" value="${reportType}"/>
        <c:param name="startDate" value="${startDate}"/>
        <c:param name="endDate" value="${endDate}"/>
        <c:param name="month" value="${month}"/>
        <c:param name="keyword" value="${keyword}"/>
        <c:param name="lowStock" value="${lowStock}"/>
    </c:url>

    <div class="quick-actions no-print" style="margin-bottom:14px">
        <a class="btn btn-primary btn-sm" href="${exportUrl}">导出 CSV</a>
        <button type="button" class="btn btn-ghost btn-sm" data-print>打印报表</button>
    </div>

    <c:if test="${reportType != 'ledger'}">
        <div class="stat-grid">
            <div class="stat-card income">
                <div class="label">收入合计</div>
                <div class="value">￥<fmt:formatNumber value="${report.totalIncome}" pattern="#,##0.00"/></div>
            </div>
            <div class="stat-card expense">
                <div class="label">支出合计</div>
                <div class="value">￥<fmt:formatNumber value="${report.totalExpense}" pattern="#,##0.00"/></div>
            </div>
            <div class="stat-card">
                <div class="label">利润</div>
                <div class="value">￥<fmt:formatNumber value="${report.totalProfit}" pattern="#,##0.00"/></div>
            </div>
            <div class="stat-card">
                <div class="label"><c:choose><c:when test="${reportType == 'goods'}">销售数量</c:when><c:otherwise>单据数量</c:otherwise></c:choose></div>
                <div class="value">
                    <c:choose>
                        <c:when test="${reportType == 'goods'}">${report.totalQuantity}</c:when>
                        <c:otherwise>${report.totalOrders}</c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </c:if>

    <div class="table-wrap">
        <table class="table">
            <c:choose>
                <c:when test="${reportType == 'goods'}">
                    <thead>
                    <tr>
                        <th>商品名称</th>
                        <th>销售数量</th>
                        <th>销售金额</th>
                        <th>单据数</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${report.rows}" var="row">
                        <tr>
                            <td>${fn:escapeXml(row.label)}</td>
                            <td class="num">${row.quantity}</td>
                            <td class="num money-in">￥<fmt:formatNumber value="${row.income}" pattern="#,##0.00"/></td>
                            <td class="num">${row.orderCount}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty report.rows}">
                        <tr>
                            <td colspan="4" class="empty">该时间范围内没有销售数据</td>
                        </tr>
                    </c:if>
                    </tbody>
                </c:when>
                <c:when test="${reportType == 'ledger'}">
                    <thead>
                    <tr>
                        <th>商品名称</th>
                        <th>分类</th>
                        <th>单位</th>
                        <th>当前库存</th>
                        <th>预警阈值</th>
                        <th>销售单价</th>
                        <th>库存金额</th>
                        <th>状态</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:set var="ledgerValue" value="0"/>
                    <c:forEach items="${ledger}" var="g">
                        <c:set var="ledgerValue" value="${ledgerValue + g.stockValue}"/>
                        <tr>
                            <td>${fn:escapeXml(g.name)}</td>
                            <td>${fn:escapeXml(g.category)}</td>
                            <td>${fn:escapeXml(g.unit)}</td>
                            <td class="num">${g.stockNum}</td>
                            <td class="num">${g.warnNum}</td>
                            <td class="num">￥<fmt:formatNumber value="${g.price}" pattern="#,##0.00"/></td>
                            <td class="num">￥<fmt:formatNumber value="${g.stockValue}" pattern="#,##0.00"/></td>
                            <td>
                                <c:choose>
                                    <c:when test="${g.stockNum <= 0}"><span class="tag danger">缺货</span></c:when>
                                    <c:when test="${g.lowStock}"><span class="tag warn">偏低</span></c:when>
                                    <c:otherwise><span class="tag success">正常</span></c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty ledger}">
                        <tr>
                            <td colspan="8" class="empty">暂无库存数据</td>
                        </tr>
                    </c:if>
                    </tbody>
                    <tfoot>
                    <tr>
                        <th colspan="6" class="text-right">库存总金额</th>
                        <th colspan="2" class="num">￥<fmt:formatNumber value="${ledgerValue}" pattern="#,##0.00"/></th>
                    </tr>
                    </tfoot>
                </c:when>
                <c:otherwise>
                    <thead>
                    <tr>
                        <th>${reportType == 'monthly' ? '月份' : '日期'}</th>
                        <th>收入</th>
                        <th>支出</th>
                        <th>利润</th>
                        <th>单据数</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${report.rows}" var="row">
                        <tr>
                            <td>${fn:escapeXml(row.label)}</td>
                            <td class="num money-in">￥<fmt:formatNumber value="${row.income}" pattern="#,##0.00"/></td>
                            <td class="num money-out">￥<fmt:formatNumber value="${row.expense}" pattern="#,##0.00"/></td>
                            <td class="num">￥<fmt:formatNumber value="${row.profit}" pattern="#,##0.00"/></td>
                            <td class="num">${row.orderCount}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty report.rows}">
                        <tr>
                            <td colspan="5" class="empty">该时间范围内没有已通过的收支单据</td>
                        </tr>
                    </c:if>
                    </tbody>
                </c:otherwise>
            </c:choose>
        </table>
    </div>
</div>

<%@ include file="/common/footer.jsp" %>
