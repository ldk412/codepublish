-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试变长参数语法（应返回 false）
SELECT satisfies_hash_partition('mcinthash'::regclass, 4, 0, variadic array[0, 0]);
-- 预期：返回 false
-- 结果：
--  satisfies_hash_partition
-- --------------------------
--  f
-- (1 row)