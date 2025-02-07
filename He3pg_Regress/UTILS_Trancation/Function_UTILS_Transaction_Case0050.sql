-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 50：在只读事务中创建分区表
-- 预备：创建分区键
ALTER TABLE comm_test ADD COLUMN partition_key INT;
-- 预期：失败（只读事务中不允许创建分区表）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE TABLE comm_test_partitioned (LIKE comm_test INCLUDING ALL) PARTITION BY RANGE (partition_key);