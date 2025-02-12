-- @testpoint: Regress, Function, Executor_Partition_join, 列表分区表的多分区匹配测试
-- @owner: sunhuiying 


--step1: 创建列表分区表 plt2_adv_p2_1 和 plt2_adv_p2_2，并插入数据
--expect: 成功

-- 确保父表 plt2_adv 已经创建
-- 如果 plt2_adv 尚未创建，需要先定义其结构
CREATE TABLE IF NOT EXISTS plt2_adv (
                                        a INT,
                                        b INT,
                                        c VARCHAR(10)
) PARTITION BY LIST (c);

-- 拆分分区（如果有需要）
--ALTER TABLE plt2_adv DETACH PARTITION IF EXISTS plt2_adv_p2;

-- 创建新的分区表
CREATE TABLE plt2_adv_p2_1 PARTITION OF plt2_adv FOR VALUES IN ('0004');
CREATE TABLE plt2_adv_p2_2 PARTITION OF plt2_adv FOR VALUES IN ('0006');

-- 插入数据到 plt2_adv
INSERT INTO plt2_adv (a, b, c)
SELECT i, i, to_char(i % 10, 'FM0000')
FROM generate_series(1, 299) i
WHERE i % 10 IN (4, 6);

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
WHERE i % 10 IN (4, 6);

-- 执行内连接查询
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.a, t2.c
FROM plt1_adv t1
         INNER JOIN plt2_adv t2 ON (t1.a = t2.a AND t1.c = t2.c)
WHERE t1.b < 10
ORDER BY t1.a;

--step3: 清理环境
--expect: 成功

-- 删除分区表
DROP TABLE IF EXISTS plt2_adv_p2_1 CASCADE;
DROP TABLE IF EXISTS plt2_adv_p2_2 CASCADE;

-- 删除 plt1_adv 表
DROP TABLE IF EXISTS plt1_adv CASCADE;

-- 更新统计信息
ANALYZE plt2_adv;