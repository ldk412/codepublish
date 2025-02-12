-- @testpoint: Regress, Function, Executor_Partition_join, 列表分区表和范围分区表的连接
-- @owner: sunhuiying 
--step1：创建列表分区表 prt1_n 和范围分区表 prt4_n；expect：成功
CREATE TABLE prt1_n (a int, b int, c varchar) PARTITION BY RANGE(c);
CREATE TABLE prt1_n_p1 PARTITION OF prt1_n FOR VALUES FROM ('0000') TO ('0250');
CREATE TABLE prt1_n_p2 PARTITION OF prt1_n FOR VALUES FROM ('0250') TO ('0500');
INSERT INTO prt1_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;

CREATE TABLE prt4_n (a int, b int, c text) PARTITION BY RANGE(a);
CREATE TABLE prt4_n_p1 PARTITION OF prt4_n FOR VALUES FROM (0) TO (300);
CREATE TABLE prt4_n_p2 PARTITION OF prt4_n FOR VALUES FROM (300) TO (500);
CREATE TABLE prt4_n_p3 PARTITION OF prt4_n FOR VALUES FROM (500) TO (600);
INSERT INTO prt4_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 599, 2) i;

--step2：执行查询（列表分区表和范围分区表的连接）；expect：无法应用分区连接
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1 LEFT JOIN prt4_n t2 ON (t1.c = t2.c);

--step3：清理环境；expect：成功
DROP TABLE IF EXISTS prt1_n CASCADE;
DROP TABLE IF EXISTS prt4_n CASCADE;