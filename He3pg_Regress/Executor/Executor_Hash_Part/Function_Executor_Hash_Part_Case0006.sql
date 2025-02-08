-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试无效模数的情况
SELECT satisfies_hash_partition('mchash'::regclass, 0, 0, NULL);
-- 预期失败：模数必须是正整数
-- 错误：
--  ERROR: modulus for hash partition must be an integer value greater than zero