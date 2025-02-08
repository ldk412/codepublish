-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试参数过多的情况
SELECT satisfies_hash_partition('mchash'::regclass, 4, 0, NULL::int, NULL::text, NULL::json);
-- 预期失败：提供的分区键数量与分区列数量不匹配
-- 错误：
--  ERROR:  number of partitioning columns (2) does not match number of partition keys provided (3)