-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 51：在事务中删除分区表并提交
-- 预备：创建分区表
CREATE TABLE comm_test_partitioned (LIKE comm_test INCLUDING ALL) PARTITION BY RANGE (partition_key);
-- 预期：成功（分区表删除后提交，分区表不存在）
BEGIN;
DROP TABLE comm_test_partitioned;
COMMIT;
-- 预期：失败（分区表不存在）
SELECT * FROM pg_partitions WHERE tablename = 'comm_test_partitioned';