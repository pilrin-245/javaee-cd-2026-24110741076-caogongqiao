-- =============================================================
-- 小型店铺收支记账与库存管理系统 数据库初始化脚本
-- 数据库：store_db   字符集：utf8mb4
-- 适用：MySQL 8.0 / 9.x
-- 说明：脚本可重复执行，会重建 4 张业务表 + 1 张配置表并写入演示数据
-- =============================================================

CREATE DATABASE IF NOT EXISTS store_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE store_db;

DROP TABLE IF EXISTS t_stock_record;
DROP TABLE IF EXISTS t_income_expense;
DROP TABLE IF EXISTS t_goods;
DROP TABLE IF EXISTS t_user;
DROP TABLE IF EXISTS t_config;

-- -------------------------------------------------------------
-- 1. 用户表（管理员 admin / 店长 manager / 收银员 cashier）
-- -------------------------------------------------------------
CREATE TABLE t_user (
    id          INT          NOT NULL AUTO_INCREMENT COMMENT '主键',
    username    VARCHAR(50)  NOT NULL COMMENT '登录账号',
    password    VARCHAR(64)  NOT NULL COMMENT '加盐 MD5 密码摘要',
    role        VARCHAR(20)  NOT NULL COMMENT '角色：admin/manager/cashier',
    name        VARCHAR(50)  NOT NULL COMMENT '姓名',
    phone       VARCHAR(20)  DEFAULT NULL COMMENT '手机号',
    status      TINYINT      NOT NULL DEFAULT 1 COMMENT '1-启用 0-禁用',
    create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_username (username)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT ='用户表';

-- -------------------------------------------------------------
-- 2. 商品表
-- -------------------------------------------------------------
CREATE TABLE t_goods (
    id          INT           NOT NULL AUTO_INCREMENT COMMENT '主键',
    name        VARCHAR(80)   NOT NULL COMMENT '商品名称',
    category    VARCHAR(40)   DEFAULT '其他' COMMENT '分类',
    unit        VARCHAR(10)   DEFAULT '件' COMMENT '单位',
    price       DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '销售单价',
    cost_price  DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '进货单价',
    stock_num   INT           NOT NULL DEFAULT 0 COMMENT '当前库存',
    warn_num    INT           NOT NULL DEFAULT 10 COMMENT '库存预警阈值',
    remark      VARCHAR(200)  DEFAULT NULL COMMENT '备注',
    status      TINYINT       NOT NULL DEFAULT 1 COMMENT '1-在售 0-停用',
    create_time DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (id),
    KEY idx_goods_name (name)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT ='商品表';

-- -------------------------------------------------------------
-- 3. 收支单据表
-- -------------------------------------------------------------
CREATE TABLE t_income_expense (
    id            INT           NOT NULL AUTO_INCREMENT COMMENT '主键',
    order_no      VARCHAR(32)   NOT NULL COMMENT '单据编号',
    type          VARCHAR(10)   NOT NULL COMMENT 'income-收入 expense-支出',
    category      VARCHAR(20)   DEFAULT '其他' COMMENT '类别：销售/进货/杂费',
    money         DECIMAL(12,2) NOT NULL DEFAULT 0 COMMENT '金额',
    remark        VARCHAR(200)  DEFAULT NULL COMMENT '备注',
    goods_id      INT           DEFAULT NULL COMMENT '关联商品（可为空）',
    quantity      INT           DEFAULT NULL COMMENT '数量（可为空）',
    user_id       INT           NOT NULL COMMENT '经办人',
    status        VARCHAR(10)   NOT NULL DEFAULT 'pending' COMMENT 'pending/approved/rejected',
    audit_user_id INT           DEFAULT NULL COMMENT '审核人',
    audit_time    DATETIME      DEFAULT NULL COMMENT '审核时间',
    create_time   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_ie_time (create_time),
    KEY idx_ie_user (user_id),
    KEY idx_ie_status (status)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT ='收支单据表';

-- -------------------------------------------------------------
-- 4. 库存变动流水表
-- -------------------------------------------------------------
CREATE TABLE t_stock_record (
    id           INT          NOT NULL AUTO_INCREMENT COMMENT '主键',
    goods_id     INT          NOT NULL COMMENT '商品',
    change_num   INT          NOT NULL COMMENT '变动数量（正数）',
    in_out_type  VARCHAR(5)   NOT NULL COMMENT 'in-入库 out-出库',
    source_type  VARCHAR(20)  DEFAULT 'adjust' COMMENT '来源：purchase/sale/reject/adjust/init',
    remark       VARCHAR(200) DEFAULT NULL COMMENT '备注',
    operate_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
    operator_id  INT          NOT NULL COMMENT '操作人',
    PRIMARY KEY (id),
    KEY idx_sr_goods (goods_id),
    KEY idx_sr_time (operate_time)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT ='库存变动流水表';

-- -------------------------------------------------------------
-- 5. 系统配置表
-- -------------------------------------------------------------
CREATE TABLE t_config (
    config_key   VARCHAR(50)  NOT NULL COMMENT '配置项',
    config_value VARCHAR(200) DEFAULT NULL COMMENT '配置值',
    remark       VARCHAR(200) DEFAULT NULL COMMENT '说明',
    PRIMARY KEY (config_key)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT ='系统配置表';

-- =============================================================
-- 初始化数据
-- =============================================================

-- 初始密码均为 123456（MD5(固定盐 + 123456)，与 com.store.util.MD5Util 一致）
INSERT INTO t_user (id, username, password, role, name, phone, status) VALUES
(1, 'admin',   '057f1466e9baf22464645bc4a666ac6f', 'admin',   '系统管理员', '13800000000', 1),
(2, 'manager', '057f1466e9baf22464645bc4a666ac6f', 'manager', '王店长',     '13800000001', 1),
(3, 'cashier', '057f1466e9baf22464645bc4a666ac6f', 'cashier', '李收银',     '13800000002', 1),
(4, 'cashier2','057f1466e9baf22464645bc4a666ac6f', 'cashier', '张收银',     '13800000003', 0);

INSERT INTO t_goods (id, name, category, unit, price, cost_price, stock_num, warn_num, remark) VALUES
(1, '可口可乐 330ml',   '饮料',   '瓶', 3.50,  2.20,  48, 20, '常温陈列'),
(2, '农夫山泉 550ml',   '饮料',   '瓶', 2.00,  1.20,  12, 20, '整箱拆卖'),
(3, '康师傅红烧牛肉面', '食品',   '袋', 4.50,  3.20,   6, 15, '热销单品'),
(4, '双汇火腿肠',       '食品',   '根', 2.50,  1.60,  80, 30, NULL),
(5, '中华铅笔 HB',      '文具',   '支', 1.50,  0.80, 100, 20, NULL),
(6, '心相印抽纸',       '日用品', '包', 6.90,  4.50,  25, 10, NULL),
(7, '益达口香糖',       '食品',   '瓶', 9.90,  6.00,   3, 10, '临近保质期注意'),
(8, '充电宝 10000mAh',  '数码',   '个', 89.00, 65.00,  9,  5, '贵重商品单独存放');

-- 收支单据（含今日、昨日、本月与上月数据，便于报表查看）
INSERT INTO t_income_expense
(order_no, type, category, money, remark, goods_id, quantity, user_id, status, audit_user_id, audit_time, create_time) VALUES
('SO20261103001', 'income',  '销售',  7.00,  '收银台零售', 1,  2, 3, 'approved', 2, DATE_SUB(NOW(), INTERVAL 3 HOUR), DATE_SUB(NOW(), INTERVAL 4 HOUR)),
('SO20261103002', 'income',  '销售', 13.50,  '顾客堂食',   3,  3, 3, 'pending',  NULL, NULL, DATE_SUB(NOW(), INTERVAL 2 HOUR)),
('PO20261103001', 'expense', '进货', 28.80,  '农夫山泉补货', 2, 24, 2, 'approved', 2, DATE_SUB(NOW(), INTERVAL 5 HOUR), DATE_SUB(NOW(), INTERVAL 5 HOUR)),
('EX20261103001', 'expense', '杂费', 50.00,  '门店电费',  NULL, NULL, 2, 'approved', 2, DATE_SUB(NOW(), INTERVAL 6 HOUR), DATE_SUB(NOW(), INTERVAL 6 HOUR)),
('SO20261102001', 'income',  '销售', 10.00,  '零售', 2, 5, 3, 'approved', 2, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
('SO20261102002', 'income',  '销售', 89.00,  '充电宝一台', 8, 1, 3, 'approved', 2, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
('SO20261101001', 'income',  '销售', 13.80,  '抽纸两包', 6, 2, 3, 'approved', 2, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
('PO20261101001', 'expense', '进货', 64.00,  '方便面补货', 3, 20, 2, 'approved', 2, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
('SO20261025001', 'income',  '销售', 15.00,  '文具零售', 5, 10, 3, 'approved', 1, DATE_SUB(NOW(), INTERVAL 9 DAY), DATE_SUB(NOW(), INTERVAL 9 DAY)),
('SO20260929001', 'income',  '销售',  7.00,  '上月零售', 1, 2, 3, 'approved', 1, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY));

INSERT INTO t_stock_record (goods_id, change_num, in_out_type, source_type, remark, operate_time, operator_id) VALUES
(2, 24, 'in',  'purchase', '进货入库：农夫山泉补货', DATE_SUB(NOW(), INTERVAL 5 HOUR), 2),
(1,  2, 'out', 'sale',     '销售出库：SO20261103001', DATE_SUB(NOW(), INTERVAL 4 HOUR), 3),
(3,  3, 'out', 'sale',     '销售出库：SO20261103002', DATE_SUB(NOW(), INTERVAL 2 HOUR), 3),
(2,  5, 'out', 'sale',     '销售出库：SO20261102001', DATE_SUB(NOW(), INTERVAL 1 DAY), 3),
(8,  1, 'out', 'sale',     '销售出库：SO20261102002', DATE_SUB(NOW(), INTERVAL 1 DAY), 3),
(6,  2, 'out', 'sale',     '销售出库：SO20261101001', DATE_SUB(NOW(), INTERVAL 2 DAY), 3),
(3, 20, 'in',  'purchase', '进货入库：方便面补货', DATE_SUB(NOW(), INTERVAL 2 DAY), 2),
(5, 10, 'out', 'sale',     '销售出库：SO20261025001', DATE_SUB(NOW(), INTERVAL 9 DAY), 3);

INSERT INTO t_config (config_key, config_value, remark) VALUES
('store_name', '幸福便利店', '店铺名称，显示在系统顶部与报表抬头'),
('default_warn_num', '10', '新增商品时默认的库存预警阈值');
