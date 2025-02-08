-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试正常情况（应返回 true）
SELECT satisfies_hash_partition('mchash'::regclass, 4, 0, 2, ''::text);
-- 预期：返回 true
-- 结果：
--  satisfies_hash_partition
-- --------------------------
--  t
-- (1 row)