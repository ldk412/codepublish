-- @testpoint: Regress, Function, Executor_Partition_join, 多级分区表的子查询删除
-- @owner: sunhuiying 
--step1：创建多级分区表 prt1_l；expect：成功
CREATE TABLE prt1_l (a int, b int, c varchar) PARTITION BY RANGE(a);
CREATE TABLE prt1_l_p1 PARTITION OF prt1_l FOR VALUES FROM (0) TO (250);
CREATE TABLE prt1_l_p2 PARTITION OF prt1_l FOR VALUES FROM (250) TO (500) PARTITION BY LIST (c);
CREATE TABLE prt1_l_p2_p1 PARTITION OF prt1_l_p2 FOR VALUES IN ('0000', '0001');
CREATE TABLE prt1_l_p2_p2 PARTITION OF prt1_l_p2 FOR VALUES IN ('0002', '0003');
CREATE TABLE prt1_l_p3 PARTITION OF prt1_l FOR VALUES FROM (500) TO (600) PARTITION BY RANGE (b);
CREATE TABLE prt1_l_p3_p1 PARTITION OF prt1_l_p3 FOR VALUES FROM (0) TO (13);
CREATE TABLE prt1_l_p3_p2 PARTITION OF prt1_l_p3 FOR VALUES FROM (13) TO (25);
INSERT INTO prt1_l SELECT i, i % 25, to_char(i % 4, 'FM0000') FROM generate_series(0, 599, 2) i;

-- 创建 int4_tbl 和 int8_tbl 表（假设需要创建这些表）
CREATE TABLE int4_tbl (f1 int);
CREATE TABLE int8_tbl (f1 int);

--step2：执行子查询删除；expect：成功
EXPLAIN (COSTS OFF)
DELETE FROM prt1_l
WHERE EXISTS (
    SELECT 1
    FROM int4_tbl,
         LATERAL (SELECT int4_tbl.f1 FROM int8_tbl LIMIT 2) ss
    WHERE prt1_l.c IS NULL);

-- 清理环境
DROP TABLE IF EXISTS int4_tbl;
DROP TABLE IF EXISTS int8_tbl;

--step3：清理环境；expect：成功
DROP TABLE IF EXISTS prt1_l CASCADE;