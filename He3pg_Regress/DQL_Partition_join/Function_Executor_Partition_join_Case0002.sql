-- @testpoint: Regress, Function, Executor_Partition_join, 创建单列分区表 prt2
-- @owner: sunhuiying 
--step1：创建分区表 prt2；expect：成功
CREATE TABLE prt2 (a int, b int, c varchar) PARTITION BY RANGE(b);
CREATE TABLE prt2_p1 PARTITION OF prt2 FOR VALUES FROM (0) TO (250);
CREATE TABLE prt2_p2 PARTITION OF prt2 FOR VALUES FROM (250) TO (500);
CREATE TABLE prt2_p3 PARTITION OF prt2 FOR VALUES FROM (500) TO (600);
INSERT INTO prt2 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(0, 599) i WHERE i % 3 = 0;

--step2：创建索引并分析表；expect：成功
CREATE INDEX iprt2_p1_b ON prt2_p1(b);
CREATE INDEX iprt2_p2_b ON prt2_p2(b);
CREATE INDEX iprt2_p3_b ON prt2_p3(b);
ANALYZE prt2;

--step3：清理环境；expect：成功
DROP TABLE IF EXISTS prt2 CASCADE;