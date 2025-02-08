-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试正常情况（应返回 false）
SELECT satisfies_hash_partition('mchash'::regclass, 4, 0, 0, ''::text);
-- 预期：返回 false
-- 结果：
--  satisfies_hash_partition
-- --------------------------
--  f
-- (1 row)