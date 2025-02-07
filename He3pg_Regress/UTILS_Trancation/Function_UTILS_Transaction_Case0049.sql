-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 49：在事务中创建分区表并回滚
-- 预备：创建分区键
ALTER TABLE comm_test ADD COLUMN partition_key INT;
-- 预期：成功（分区表创建后回滚，分区表不存在）
BEGIN;
CREATE TABLE comm_test_partitioned (LIKE comm_test INCLUDING ALL) PARTITION BY RANGE (partition_key);
ROLLBACK;
-- 预期：失败（分区表不存在）
SELECT * FROM pg_partitions WHERE tablename = 'comm_test_partitioned';