-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试无效 OID 的情况
SELECT satisfies_hash_partition(0, 4, 0, NULL);
-- 预期：返回错误
-- 结果：
-- ERROR: could not open relation with OID 0