-- @testpoint: Regress, Function, Executor_Partition_join, 启用分区连接并创建单列分区表
-- @owner: sunhuiying 
--step1：启用分区连接；expect：成功
SET enable_partitionwise_join TO true;

--step2：创建分区表 prt1；expect：成功
CREATE TABLE prt1 (a int, b int, c varchar) PARTITION BY RANGE(a);
CREATE TABLE prt1_p1 PARTITION OF prt1 FOR VALUES FROM (0) TO (250);
CREATE TABLE prt1_p2 PARTITION OF prt1 FOR VALUES FROM (250) TO (500);
CREATE TABLE prt1_p3 PARTITION OF prt1 FOR VALUES FROM (500) TO (600);
INSERT INTO prt1 SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(0, 599) i WHERE i % 2 = 0;

--step3：创建索引并分析表；expect：成功
CREATE INDEX iprt1_p1_a ON prt1_p1(a);
CREATE INDEX iprt1_p2_a ON prt1_p2(a);
CREATE INDEX iprt1_p3_a ON prt1_p3(a);
ANALYZE prt1;

--step4：清理环境；expect：成功
DROP TABLE IF EXISTS prt1 CASCADE;
RESET enable_partitionwise_join;