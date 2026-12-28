<%@ include file="/common/header.jsp" %>

<div class="card" style="max-width:860px">
    <div class="card-title">
        <h3>${empty goods ? '新增商品' : '编辑商品'}</h3>
        <a class="sub" href="${ctx}/goods?action=list">返回商品列表</a>
    </div>

    <form method="post" action="${ctx}/goods" autocomplete="off">
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="_token" value="${formToken}">
        <c:if test="${not empty goods}">
            <input type="hidden" name="id" value="${goods.id}">
        </c:if>

        <div class="form-grid">
            <div class="field">
                <label>商品名称 *</label>
                <input type="text" name="name" required maxlength="80" value="<c:out value='${goods.name}'/>"
                       placeholder="例如：可口可乐 330ml">
            </div>
            <div class="field">
                <label>商品分类</label>
                <input type="text" name="category" list="categoryOptions" maxlength="40"
                       value="${empty goods ? '其他' : goods.category}">
                <datalist id="categoryOptions">
                    <c:forEach items="${categories}" var="cat">
                        <option value="${fn:escapeXml(cat)}"></option>
                    </c:forEach>
                </datalist>
            </div>
            <div class="field">
                <label>单位</label>
                <input type="text" name="unit" maxlength="10" value="${empty goods ? '件' : goods.unit}">
            </div>
            <div class="field">
                <label>销售单价（元）*</label>
                <input type="number" name="price" min="0" step="0.01" required value="${goods.price}">
            </div>
            <div class="field">
                <label>进货成本价（元）</label>
                <input type="number" name="costPrice" min="0" step="0.01" value="${goods.costPrice}">
            </div>
            <div class="field">
                <label>库存预警阈值</label>
                <input type="number" name="warnNum" min="0" step="1"
                       value="${empty goods ? defaultWarnNum : goods.warnNum}">
                <span class="hint-text">库存小于等于该值时进入预警列表</span>
            </div>

            <c:choose>
                <c:when test="${empty goods}">
                    <div class="field">
                        <label>期初库存</label>
                        <input type="number" name="initStock" min="0" step="1" value="0">
                        <span class="hint-text">新增后写入库存流水，后续调整请走「出入库」</span>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="field">
                        <label>当前库存</label>
                        <input type="text" value="${goods.stockNum} ${fn:escapeXml(goods.unit)}" disabled>
                        <span class="hint-text">库存不可直接修改，请使用出入库操作</span>
                    </div>
                    <div class="field">
                        <label>商品状态</label>
                        <select name="status">
                            <option value="1" ${goods.status == 1 ? 'selected' : ''}>在售</option>
                            <option value="0" ${goods.status == 0 ? 'selected' : ''}>停用</option>
                        </select>
                    </div>
                </c:otherwise>
            </c:choose>

            <div class="field full">
                <label>备注</label>
                <textarea name="remark" maxlength="200" placeholder="选填"><c:out value="${goods.remark}"/></textarea>
            </div>
        </div>

        <div class="form-actions">
            <a class="btn btn-ghost" href="${ctx}/goods?action=list">取消</a>
            <button type="submit" class="btn btn-primary">保存</button>
        </div>
    </form>
</div>

<%@ include file="/common/footer.jsp" %>
