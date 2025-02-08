-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试参数类型错误的情况
SELECT satisfies_hash_partition('mchash'::regclass, 2, 1, NULL::int, NULL::int);
-- 预期失败：分区键类型不匹配
-- 错误：
--  ERROR:  column 2 of the partition key has type "text", but supplied value is of type "integer"