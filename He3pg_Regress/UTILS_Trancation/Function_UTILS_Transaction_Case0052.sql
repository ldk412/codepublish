-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 52：在事务中删除分区表并回滚
-- 预备：创建分区表
CREATE TABLE comm_test_partitioned (LIKE comm_test INCLUDING ALL) PARTITION BY RANGE (partition_key);
-- 预期：成功（分区表删除后回滚，分区表仍然存在）
BEGIN;
DROP TABLE comm_test_partitioned;
ROLLBACK;
-- 预期：成功（分区表仍然存在）
SELECT * FROM pg_partitions WHERE tablename = 'comm_test_partitioned';