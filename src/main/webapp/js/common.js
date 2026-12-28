(function () {
    'use strict';

    // 侧边栏移动端展开/收起
    var toggle = document.querySelector('.menu-toggle');
    var sidebar = document.querySelector('.sidebar');
    var mask = document.querySelector('.mobile-mask');
    if (toggle && sidebar) {
        toggle.addEventListener('click', function () {
            sidebar.classList.toggle('open');
            if (mask) {
                mask.classList.toggle('show');
            }
        });
    }
    if (mask && sidebar) {
        mask.addEventListener('click', function () {
            sidebar.classList.remove('open');
            mask.classList.remove('show');
        });
    }

    // 危险操作二次确认
    document.querySelectorAll('[data-confirm]').forEach(function (el) {
        el.addEventListener('click', function (event) {
            var message = el.getAttribute('data-confirm') || '确认执行该操作？';
            if (!window.confirm(message)) {
                event.preventDefault();
            }
        });
    });

    // 提示信息自动淡出
    document.querySelectorAll('.alert').forEach(function (alert) {
        window.setTimeout(function () {
            alert.style.transition = 'opacity .4s';
            alert.style.opacity = '0';
            window.setTimeout(function () {
                alert.style.display = 'none';
            }, 400);
        }, 4000);
    });

    // 销售登记：选择商品后自动带出金额
    var goodsSelect = document.getElementById('goodsSelect');
    var quantityInput = document.getElementById('quantityInput');
    var moneyInput = document.getElementById('moneyInput');
    if (goodsSelect && quantityInput && moneyInput) {
        var syncMoney = function () {
            var option = goodsSelect.options[goodsSelect.selectedIndex];
            if (!option || !option.value) {
                return;
            }
            var price = parseFloat(option.getAttribute('data-price') || '0');
            var quantity = parseInt(quantityInput.value || '0', 10);
            if (price > 0 && quantity > 0) {
                moneyInput.value = (price * quantity).toFixed(2);
            }
        };
        goodsSelect.addEventListener('change', syncMoney);
        quantityInput.addEventListener('input', syncMoney);
    }

    // 支出类型切换：进货需要选择商品
    var categorySelect = document.getElementById('categorySelect');
    var goodsField = document.getElementById('goodsField');
    var quantityField = document.getElementById('quantityField');
    if (categorySelect && goodsField) {
        var syncCategory = function () {
            var purchase = categorySelect.value === '进货';
            goodsField.style.display = purchase ? '' : 'none';
            if (quantityField) {
                quantityField.style.display = purchase ? '' : 'none';
            }
        };
        categorySelect.addEventListener('change', syncCategory);
        syncCategory();
    }

    // 打印小票
    document.querySelectorAll('[data-print]').forEach(function (el) {
        el.addEventListener('click', function () {
            window.print();
        });
    });
})();
