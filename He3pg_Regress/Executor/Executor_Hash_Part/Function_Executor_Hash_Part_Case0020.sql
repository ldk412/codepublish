-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试变长参数语法（参数长度错误）
SELECT satisfies_hash_partition('mcinthash'::regclass, 4, 0, variadic array[]::int[]);
-- 预期失败：提供的分区键数量与分区列数量不匹配
-- 错误：
--  ERROR:  number of partitioning columns (2) does not match number of partition keys provided (0)