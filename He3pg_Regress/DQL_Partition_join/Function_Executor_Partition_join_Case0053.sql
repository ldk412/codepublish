-- @testpoint: Regress, Function, Executor_Partition_join, 范围分区表的多分区匹配测试
-- @owner: sunhuiying 


--step1: 创建范围分区表 prt2_adv_p3_1 和 prt2_adv_p3_2，并插入数据
--expect: 成功

-- 确保父表 prt2_adv 已经创建
-- 如果 prt2_adv 尚未创建，需要先定义其结构
CREATE TABLE IF NOT EXISTS prt2_adv (
                                        a INT,
                                        b INT,
                                        c VARCHAR(10)
) PARTITION BY RANGE (b);

-- 拆分分区（如果有需要）
--ALTER TABLE prt2_adv DETACH PARTITION IF EXISTS prt2_adv_p3;

-- 创建新的分区表
CREATE TABLE prt2_adv_p3_1 PARTITION OF prt2_adv FOR VALUES FROM (350) TO (375);
CREATE TABLE prt2_adv_p3_2 PARTITION OF prt2_adv FOR VALUES FROM (375) TO (500);

-- 插入数据到 prt2_adv
INSERT INTO prt2_adv (a, b, c)
SELECT i % 25, i, to_char(i, 'FM0000')
FROM generate_series(350, 499) i;

-- 更新统计信息，优化查询计划
ANALYZE prt2_adv;

--step2: 执行内连接查询
--expect: 成功

-- 确保 prt1_adv 表已经创建
CREATE TABLE IF NOT EXISTS prt1_adv (
                                        a INT,
                                        b INT,
                                        c VARCHAR(10)
);

-- 插入测试数据到 prt1_adv
INSERT INTO prt1_adv (a, b, c)
SELECT i % 25, 0, to_char(i, 'FM0000')
FROM generate_series(350, 499) i;

-- 执行内连接查询
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c
FROM prt1_adv t1
         INNER JOIN prt2_adv t2 ON (t1.a = t2.b)
WHERE t1.b = 0
ORDER BY t1.a, t2.b;

-- 获取查询结果
SELECT t1.a, t1.c, t2.b, t2.c
FROM prt1_adv t1
         INNER JOIN prt2_adv t2 ON (t1.a = t2.b)
WHERE t1.b = 0
ORDER BY t1.a, t2.b;

--step3: 清理环境
--expect: 成功

-- 删除分区表
DROP TABLE IF EXISTS prt2_adv_p3_1 CASCADE;
DROP TABLE IF EXISTS prt2_adv_p3_2 CASCADE;

-- 删除 prt1_adv 表
DROP TABLE IF EXISTS prt1_adv CASCADE;

-- 更新统计信息
ANALYZE prt2_adv;

-- 删除父表（可选，如果不需要保留）
-- DROP TABLE IF EXISTS prt2_adv CASCADE;