-- @testpoint: Regress, Function, Executor_Partition_join, 列表分区表的额外分区测试
-- @owner: sunhuiying 


--step1: 创建列表分区表 plt2_adv_extra，并插入数据
--expect: 成功

-- 确保父表 plt2_adv 已经创建
-- 如果 plt2_adv 尚未创建，需要先定义其结构
CREATE TABLE IF NOT EXISTS plt2_adv (
                                        a INT,
                                        b INT,
                                        c VARCHAR(10)
) PARTITION BY LIST (c);

-- 创建新的分区表
CREATE TABLE plt2_adv_extra PARTITION OF plt2_adv FOR VALUES IN ('0000');

-- 插入数据到 plt2_adv_extra
INSERT INTO plt2_adv_extra VALUES (0, 0, '0000');

-- 更新统计信息，优化查询计划
ANALYZE plt2_adv;

--step2: 执行内连接查询
--expect: 成功

-- 确保 plt1_adv 表已经创建
CREATE TABLE IF NOT EXISTS plt1_adv (
                                        a INT,
                                        b INT,
                                        c VARCHAR(10)
);

-- 插入测试数据到 plt1_adv
INSERT INTO plt1_adv (a, b, c)
SELECT i, i, to_char(i % 10, 'FM0000')
FROM generate_series(1, 299) i
WHERE i % 10 IN (0, 4, 6);

-- 执行内连接查询
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c
FROM plt1_adv t1
         INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c)
WHERE t1.b < 10
ORDER BY t1.a;

-- 获取查询结果
SELECT t1.a, t1.c, t2.a, t2.c
FROM plt1_adv t1
         INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c)
WHERE t1.b < 10
ORDER BY t1.a;

--step3: 清理环境
--expect: 成功

-- 删除分区表
DROP TABLE IF EXISTS plt2_adv_extra CASCADE;

-- 删除 plt1_adv 表
DROP TABLE IF EXISTS plt1_adv CASCADE;

-- 更新统计信息
ANALYZE plt2_adv;

-- 删除父表（可选，如果不需要保留）
-- DROP TABLE IF EXISTS plt2_adv CASCADE;