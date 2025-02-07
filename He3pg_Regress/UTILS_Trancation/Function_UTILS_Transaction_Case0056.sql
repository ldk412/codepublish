-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 56：在事务中删除分区并提交
-- 预备：创建分区
CREATE TABLE comm_test_partition_1 PARTITION OF comm_test_partitioned FOR VALUES FROM (1) TO (10);
-- 预期：成功（分区删除后提交，分区不存在）
BEGIN;
DROP TABLE comm_test_partition_1;
COMMIT;
-- 预期：失败（分区不存在）
SELECT * FROM pg_partitions WHERE tablename = 'comm_test_partition_1';