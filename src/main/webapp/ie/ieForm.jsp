<%@ include file="/common/header.jsp" %>

<div class="card" style="max-width:820px">
    <div class="card-title">
        <h3>收支登记</h3>
        <a class="sub" href="${ctx}/ie?action=list">返回流水列表</a>
    </div>

    <c:if test="${me.cashier}">
        <div class="alert success">收银员登记销售后为「待审核」状态，库存立即扣减；店长驳回时库存自动回滚。</div>
    </c:if>

    <form method="post" action="${ctx}/ie" autocomplete="off">
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="_token" value="${formToken}">

        <div class="form-grid">
            <div class="field">
                <label>业务类型</label>
                <select name="type" id="typeSelect" ${me.cashier ? 'disabled' : ''}>
                    <option value="income" ${defaultType == 'income' ? 'selected' : ''}>收入（销售）</option>
                    <option value="expense" ${defaultType == 'expense' ? 'selected' : ''}>支出（进货 / 杂费）</option>
                </select>
                <c:if test="${me.cashier}">
                    <input type="hidden" name="type" value="income">
                </c:if>
            </div>

            <div class="field">
                <label>收支类别</label>
                <select name="category" id="categorySelect">
                    <option value="销售">销售</option>
                    <option value="进货">进货</option>
                    <option value="杂费">杂费</option>
                </select>
                <span class="hint-text">收入固定为销售；支出选择进货或杂费</span>
            </div>

            <div class="field full" id="goodsField">
                <label>选择商品</label>
                <select name="goodsId" id="goodsSelect">
                    <option value="">请选择商品</option>
                    <c:forEach items="${goodsList}" var="g">
                        <option value="${g.id}" data-price="${g.price}" data-stock="${g.stockNum}">
                                ${fn:escapeXml(g.name)}（库存 ${g.stockNum} ${fn:escapeXml(g.unit)}，单价 ￥${g.price}）
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="field" id="quantityField">
                <label>数量</label>
                <input type="number" name="quantity" id="quantityInput" min="1" step="1" value="1">
            </div>

            <div class="field">
                <label>金额（元）</label>
                <input type="number" name="money" id="moneyInput" min="0.01" step="0.01" placeholder="销售金额自动计算，可手动修改">
                <span class="hint-text">进货 / 杂费请手动填写实际金额</span>
            </div>

            <div class="field full">
                <label>备注</label>
                <textarea name="remark" maxlength="200" placeholder="例如：顾客现金支付 / 供应商送货"></textarea>
            </div>
        </div>

        <div class="form-actions">
            <a class="btn btn-ghost" href="${ctx}/ie?action=list">取消</a>
            <button type="submit" class="btn btn-primary">提交单据</button>
        </div>
    </form>
</div>

<script>
    (function () {
        var typeSelect = document.getElementById('typeSelect');
        var categorySelect = document.getElementById('categorySelect');
        var goodsField = document.getElementById('goodsField');
        var quantityField = document.getElementById('quantityField');
        var moneyInput = document.getElementById('moneyInput');
        var goodsSelect = document.getElementById('goodsSelect');
        var quantityInput = document.getElementById('quantityInput');

        function syncType() {
            var income = !typeSelect || typeSelect.value === 'income';
            if (income) {
                categorySelect.value = '销售';
                categorySelect.disabled = true;
                goodsField.style.display = '';
                quantityField.style.display = '';
            } else {
                categorySelect.disabled = false;
                if (categorySelect.value === '销售') {
                    categorySelect.value = '杂费';
                }
                syncCategory();
            }
        }

        function syncCategory() {
            var income = typeSelect && typeSelect.value === 'income';
            var purchase = categorySelect.value === '进货';
            goodsField.style.display = (income || purchase) ? '' : 'none';
            quantityField.style.display = (income || purchase) ? '' : 'none';
            if (!purchase && !income) {
                moneyInput.value = '';
            }
        }

        if (typeSelect) {
            typeSelect.addEventListener('change', syncType);
        }
        categorySelect.addEventListener('change', syncCategory);
        syncType();
        syncCategory();
    })();
</script>

<%@ include file="/common/footer.jsp" %>
