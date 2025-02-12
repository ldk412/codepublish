-- @testpoint: Regress, Function, Executor_Partition_join, 范围分区表的分区键范围不匹配
-- @owner: sunhuiying 
--step1：创建范围分区表 prt1_n 和 prt4_n；expect：成功
CREATE TABLE prt1_n (a int, b int, c varchar) PARTITION BY RANGE(c);
CREATE TABLE prt1_n_p1 PARTITION OF prt1_n FOR VALUES FROM ('0000') TO ('0250');
CREATE TABLE prt1_n_p2 PARTITION OF prt1_n FOR VALUES FROM ('0250') TO ('0500');
INSERT INTO prt1_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;
ANALYZE prt1_n;

CREATE TABLE prt4_n (a int, b int, c text) PARTITION BY RANGE(a);
CREATE TABLE prt4_n_p1 PARTITION OF prt4_n FOR VALUES FROM (0) TO (300);
CREATE TABLE prt4_n_p2 PARTITION OF prt4_n FOR VALUES FROM (300) TO (500);
CREATE TABLE prt4_n_p3 PARTITION OF prt4_n FOR VALUES FROM (500) TO (600);
INSERT INTO prt4_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 599, 2) i;
ANALYZE prt4_n;

-- 创建 prt2_n 表（假设需要创建此表）
CREATE TABLE prt2_n (a int, b int, c text) PARTITION BY RANGE(a);
CREATE TABLE prt2_n_p1 PARTITION OF prt2_n FOR VALUES FROM (0) TO (250);
CREATE TABLE prt2_n_p2 PARTITION OF prt2_n FOR VALUES FROM (250) TO (500);
INSERT INTO prt2_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;
ANALYZE prt2_n;

--step2：执行查询（分区键范围不匹配）；expect：无法应用分区连接
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1, prt4_n t2 WHERE t1.a = t2.a;

EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1, prt4_n t2, prt2_n t3 WHERE t1.a = t2.a AND t1.a = t3.b;

--step3：清理环境；expect：成功
DROP TABLE IF EXISTS prt1_n CASCADE;
DROP TABLE IF EXISTS prt4_n CASCADE;
DROP TABLE IF EXISTS prt2_n CASCADE;