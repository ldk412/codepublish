-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试余数过大的情况
SELECT satisfies_hash_partition('mchash'::regclass, 1, 1, NULL);
-- 预期失败：余数必须小于模数
-- 错误：
--  ERROR:  remainder for hash partition must be less than modulus