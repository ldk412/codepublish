-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试分区表而不是父表的情况
SELECT satisfies_hash_partition('mchash1'::regclass, 4, 0, NULL);
-- 预期失败：表不是哈希分区表
-- 错误：
--  ERROR:  "mchash1" is not a hash partitioned table