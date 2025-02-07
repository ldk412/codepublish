-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 54：在事务中创建分区并回滚
-- 预备：创建分区表
CREATE TABLE comm_test_partitioned (LIKE comm_test INCLUDING ALL) PARTITION BY RANGE (partition_key);
-- 预期：成功（分区创建后回滚，分区不存在）
BEGIN;
CREATE TABLE comm_test_partition_1 PARTITION OF comm_test_partitioned FOR VALUES FROM (1) TO (10);
ROLLBACK;
-- 预期：失败（分区不存在）
SELECT * FROM pg_partitions WHERE tablename = 'comm_test_partition_1';