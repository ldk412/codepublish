-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试余数过小的情况
SELECT satisfies_hash_partition('mchash'::regclass, 1, -1, NULL);
-- 预期失败：余数必须是非负整数
-- 错误：
--  ERROR: remainder for hash partition must be an integer value greater than or equal to zero