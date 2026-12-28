<%@ include file="/common/header.jsp" %>

<div class="card" style="max-width:760px">
    <div class="card-title">
        <h3>出入库操作</h3>
        <a class="sub" href="${ctx}/stock?action=records">查看库存流水</a>
    </div>

    <div class="alert success">库存变动会实时写入库存流水；出库数量大于当前库存时将被拦截。</div>

    <form method="post" action="${ctx}/stock" autocomplete="off">
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="_token" value="${formToken}">

        <div class="form-grid">
            <div class="field full">
                <label>选择商品 *</label>
                <select name="goodsId" id="goodsSelect" required>
                    <option value="">请选择商品</option>
                    <c:forEach items="${goodsList}" var="g">
                        <option value="${g.id}" data-stock="${g.stockNum}" data-unit="${fn:escapeXml(g.unit)}"
                                ${selectedGoodsId == g.id ? 'selected' : ''}>
                                ${fn:escapeXml(g.name)}（当前库存 ${g.stockNum} ${fn:escapeXml(g.unit)}）
                        </option>
                    </c:forEach>
                </select>
                <span class="hint-text" id="stockHint">选择商品后显示当前库存</span>
            </div>

            <div class="field">
                <label>操作类型 *</label>
                <select name="inOutType">
                    <option value="in" ${defaultType == 'in' ? 'selected' : ''}>入库（增加库存）</option>
                    <option value="out" ${defaultType == 'out' ? 'selected' : ''}>出库（减少库存）</option>
                </select>
            </div>

            <div class="field">
                <label>变动数量 *</label>
                <input type="number" name="changeNum" min="1" step="1" required value="1">
            </div>

            <div class="field full">
                <label>备注</label>
                <textarea name="remark" maxlength="200" placeholder="例如：供应商补货 / 破损报废 / 盘点调整"></textarea>
            </div>
        </div>

        <div class="form-actions">
            <a class="btn btn-ghost" href="${ctx}/stock?action=list">取消</a>
            <button type="submit" class="btn btn-primary">提交</button>
        </div>
    </form>
</div>

<script>
    (function () {
        var select = document.getElementById('goodsSelect');
        var hint = document.getElementById('stockHint');
        if (!select || !hint) {
            return;
        }
        function refresh() {
            var option = select.options[select.selectedIndex];
            if (option && option.value) {
                hint.textContent = '当前库存：' + option.getAttribute('data-stock') + ' ' + option.getAttribute('data-unit');
            } else {
                hint.textContent = '选择商品后显示当前库存';
            }
        }
        select.addEventListener('change', refresh);
        refresh();
    })();
</script>

<%@ include file="/common/footer.jsp" %>
