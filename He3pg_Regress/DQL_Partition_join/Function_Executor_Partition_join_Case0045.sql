-- @testpoint: Regress, Function, Executor_Partition_join, 不同分区列表的分区表连接
-- @owner: sunhuiying 
---step1：创建分区表 prt1_n 和 prt2_n；expect：成功
CREATE TABLE prt1_n (a int, b int, c varchar) PARTITION BY RANGE(c);
CREATE TABLE prt1_n_p1 PARTITION OF prt1_n FOR VALUES FROM ('0000') TO ('0250');
CREATE TABLE prt1_n_p2 PARTITION OF prt1_n FOR VALUES FROM ('0250') TO ('0500');
INSERT INTO prt1_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;

CREATE TABLE prt2_n (a int, b int, c text) PARTITION BY LIST(c);
CREATE TABLE prt2_n_p1 PARTITION OF prt2_n FOR VALUES IN ('0000', '0003', '0004', '0010', '0006', '0007');
CREATE TABLE prt2_n_p2 PARTITION OF prt2_n FOR VALUES IN ('0001', '0005', '0002', '0009', '0008', '0011');
INSERT INTO prt2_n SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;

-- 创建 plt1 表（假设需要创建此表）
CREATE TABLE plt1 (a int, b int, c varchar) PARTITION BY RANGE(c);
CREATE TABLE plt1_p1 PARTITION OF plt1 FOR VALUES FROM ('0000') TO ('0250');
CREATE TABLE plt1_p2 PARTITION OF plt1 FOR VALUES FROM ('0250') TO ('0500');
INSERT INTO plt1 SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;

--step2：执行查询（不同分区列表的分区表连接）；expect：无法应用分区连接
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c
FROM prt1_n t1
         JOIN prt2_n t2 ON (t1.c = t2.c)
         JOIN plt1 t3 ON (t1.c = t3.c);

--step3：清理环境；expect：成功
DROP TABLE IF EXISTS prt1_n CASCADE;
DROP TABLE IF EXISTS prt2_n CASCADE;
DROP TABLE IF EXISTS plt1 CASCADE;