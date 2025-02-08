-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试变长参数语法（应返回 true）
SELECT satisfies_hash_partition('mcinthash'::regclass, 4, 0, variadic array[0, 1]);
-- 预期：返回 true
-- 结果：
--  satisfies_hash_partition
-- --------------------------
--  t
-- (1 row)