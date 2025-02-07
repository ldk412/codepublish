-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 53：在事务中创建分区并提交
-- 预备：创建分区表
CREATE TABLE comm_test_partitioned (LIKE comm_test INCLUDING ALL) PARTITION BY RANGE (partition_key);
-- 预期：成功（分区创建后提交，分区存在）
BEGIN;
CREATE TABLE comm_test_partition_1 PARTITION OF comm_test_partitioned FOR VALUES FROM (1) TO (10);
COMMIT;
-- 预期：成功（分区存在）
SELECT * FROM pg_partitions WHERE tablename = 'comm_test_partition_1';