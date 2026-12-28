package com.store.service;

import com.store.dao.GoodsDao;
import com.store.dao.UserDao;
import com.store.entity.Goods;
import com.store.entity.User;
import com.store.util.DBUtil;
import org.junit.AfterClass;
import org.junit.Assume;
import org.junit.BeforeClass;
import org.junit.Test;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

/**
 * 异常路径与并发自动化测试：
 * 非法参数、越权访问、重复审核、库存临界 1 件并发抢购。
 * 依赖已初始化的 store_db 数据库与初始账号。
 */
public class ExceptionPathTest {

    private static final GoodsDao GOODS_DAO = new GoodsDao();
    private static User cashier;
    private static User manager;
    private static Integer goodsId;
    private static Integer raceGoodsId;

    @BeforeClass
    public static void setUp() {
        try {
            cashier = new UserDao().findByUsername("cashier");
            manager = new UserDao().findByUsername("manager");
        } catch (Exception e) {
            Assume.assumeTrue("数据库不可用，跳过集成测试：" + e.getMessage(), false);
        }
        Assume.assumeNotNull(cashier, manager);

        goodsId = createGoods("JUnit 异常路径商品", 20);
        raceGoodsId = createGoods("JUnit 并发临界商品", 1);
    }

    private static Integer createGoods(String name, int stock) {
        Goods g = new Goods();
        g.setName(name);
        g.setCategory("测试");
        g.setUnit("件");
        g.setPrice(new BigDecimal("10.00"));
        g.setCostPrice(new BigDecimal("5.00"));
        g.setStockNum(stock);
        g.setWarnNum(5);
        g.setStatus(1);
        return GOODS_DAO.insert(g);
    }

    @Test
    public void testNegativeQuantityRejected() {
        try {
            new IEService().createSale(cashier, goodsId, -1, null, "JUnit 负数数量");
            fail("负数数量应被拒绝");
        } catch (BusinessException expected) {
            assertTrue(expected.getMessage().contains("大于 0"));
        }
    }

    @Test
    public void testNegativeMoneyRejected() {
        int before = GOODS_DAO.findById(goodsId).getStockNum();
        try {
            new IEService().createSale(cashier, goodsId, 1, new BigDecimal("-5.00"), "JUnit 负数金额");
            fail("负数金额应被拒绝");
        } catch (BusinessException expected) {
            assertTrue(expected.getMessage().contains("大于 0"));
        }
        assertEquals(before, GOODS_DAO.findById(goodsId).getStockNum().intValue());
    }

    @Test
    public void testCashierCannotPurchaseOrApprove() {
        try {
            new IEService().createPurchase(cashier, goodsId, 1, new BigDecimal("5.00"), "JUnit 越权进货");
            fail("收银员不得进货");
        } catch (BusinessException expected) {
            assertTrue(expected.getMessage().contains("无权"));
        }
        try {
            new IEService().createExpense(cashier, new BigDecimal("1.00"), "JUnit 越权杂费");
            fail("收银员不得登记杂费");
        } catch (BusinessException expected) {
            assertTrue(expected.getMessage().contains("无权"));
        }
    }

    @Test
    public void testDuplicateApproveRejected() {
        IEService service = new IEService();
        com.store.entity.IncomeExpense ie = service.createSale(cashier, goodsId, 1, null, "JUnit 重复审核");
        service.approve(ie.getId(), manager);
        try {
            service.reject(ie.getId(), manager, "重复处理");
            fail("已审核单据不得再次驳回");
        } catch (BusinessException expected) {
            assertTrue(expected.getMessage().contains("已处理"));
        }
    }

    @Test
    public void testConcurrentLastItemNoOversell() throws InterruptedException {
        final IEService service = new IEService();
        final AtomicInteger success = new AtomicInteger(0);
        final AtomicInteger blocked = new AtomicInteger(0);
        CountDownLatch start = new CountDownLatch(1);
        CountDownLatch done = new CountDownLatch(2);

        for (int i = 0; i < 2; i++) {
            new Thread(() -> {
                try {
                    start.await();
                    service.createSale(cashier, raceGoodsId, 1, null, "JUnit 并发抢最后一件");
                    success.incrementAndGet();
                } catch (BusinessException expected) {
                    blocked.incrementAndGet();
                } catch (InterruptedException ignored) {
                    Thread.currentThread().interrupt();
                } finally {
                    done.countDown();
                }
            }).start();
        }
        start.countDown();
        done.await();

        assertEquals("仅允许一单成功", 1, success.get());
        assertEquals("另一单必须被库存不足拦截", 1, blocked.get());
        assertEquals("最终库存必须为 0，不得为负", 0, GOODS_DAO.findById(raceGoodsId).getStockNum().intValue());
    }

    @AfterClass
    public static void tearDown() {
        clean(goodsId);
        clean(raceGoodsId);
    }

    private static void clean(Integer id) {
        if (id == null) {
            return;
        }
        try (Connection conn = DBUtil.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement("DELETE FROM t_stock_record WHERE goods_id = ?")) {
                ps.setInt(1, id);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = conn.prepareStatement("DELETE FROM t_income_expense WHERE goods_id = ?")) {
                ps.setInt(1, id);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = conn.prepareStatement("DELETE FROM t_goods WHERE id = ?")) {
                ps.setInt(1, id);
                ps.executeUpdate();
            }
        } catch (Exception ignored) {
            // 清理失败不影响测试结果
        }
    }
}
