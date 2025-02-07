-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 57：在事务中删除分区并回滚
-- 预备：创建分区
CREATE TABLE comm_test_partition_1 PARTITION OF comm_test_partitioned FOR VALUES FROM (1) TO (10);
-- 预期：成功（分区删除后回滚，分区仍然存在）
BEGIN;
DROP TABLE comm_test_partition_1;
ROLLBACK;
-- 预期：成功（分区仍然存在）
SELECT * FROM pg_partitions WHERE tablename = 'comm_test_partition_1';