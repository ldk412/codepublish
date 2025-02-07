-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 55：在只读事务中创建分区
-- 预备：创建分区表
CREATE TABLE comm_test_partitioned (LIKE comm_test INCLUDING ALL) PARTITION BY RANGE (partition_key);
-- 预期：失败（只读事务中不允许创建分区）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE TABLE comm_test_partition_1 PARTITION OF comm_test_partitioned FOR VALUES FROM (1) TO (10);