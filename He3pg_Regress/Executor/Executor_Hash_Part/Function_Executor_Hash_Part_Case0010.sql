-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试余数为空的情况
SELECT satisfies_hash_partition('mchash'::regclass, 4, NULL, NULL);
-- 预期：返回false
-- 结果：
--  satisfies_hash_partition
-- --------------------------
--  f
-- (1 row)