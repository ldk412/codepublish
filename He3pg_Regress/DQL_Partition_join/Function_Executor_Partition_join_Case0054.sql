-- @testpoint: Regress, Function, Executor_Partition_join, 范围分区表的默认分区测试
-- @owner: sunhuiying
--step1：创建范围分区表 prt1_adv 和 prt2_adv；expect：成功
DROP TABLE IF EXISTS prt1_adv CASCADE;
DROP TABLE IF EXISTS prt2_adv CASCADE;
DROP TABLE IF EXISTS prt2_adv_p3 CASCADE;
CREATE TABLE prt1_adv (a int, b int, c varchar) PARTITION BY RANGE (a);
CREATE TABLE prt1_adv_p1 PARTITION OF prt1_adv FOR VALUES FROM (100) TO (200);
CREATE TABLE prt1_adv_p2 PARTITION OF prt1_adv FOR VALUES FROM (200) TO (300);
--CREATE TABLE prt1_adv_p3 PARTITION OF prt1_adv FOR VALUES FROM (300) TO (400);
CREATE INDEX prt1_adv_a_idx ON prt1_adv (a);
--INSERT INTO prt1_adv SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(100, 399) i;
--ANALYZE prt1_adv;

CREATE TABLE prt2_adv (a int, b int, c varchar) PARTITION BY RANGE (b);
CREATE TABLE prt2_adv_p1 PARTITION OF prt2_adv FOR VALUES FROM (100) TO (150);
CREATE TABLE prt2_adv_p2 PARTITION OF prt2_adv FOR VALUES FROM (200) TO (300);
CREATE TABLE prt2_adv_p3 PARTITION OF prt2_adv FOR VALUES FROM (350) TO (500);
CREATE INDEX prt2_adv_b_idx ON prt2_adv (b);
INSERT INTO prt2_adv_p1 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(100, 149) i;
INSERT INTO prt2_adv_p2 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(200, 299) i;
INSERT INTO prt2_adv_p3 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(350, 499) i;
ANALYZE prt2_adv;

--step2：设置默认分区；expect：成功
ALTER TABLE prt1_adv DETACH PARTITION prt1_adv_p1;
ALTER TABLE prt1_adv ATTACH PARTITION prt1_adv_p1 DEFAULT;
--ALTER TABLE prt1_adv DETACH PARTITION prt1_adv_p3;

--step3：执行内连接查询；expect：成功
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;

SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_adv t1 INNER JOIN prt2_adv t2 ON (t1.a = t2.b) WHERE t1.b = 0 ORDER BY t1.a, t2.b;

--step4：清理环境；expect：成功
DROP TABLE IF EXISTS prt1_adv CASCADE;
DROP TABLE IF EXISTS prt2_adv CASCADE;