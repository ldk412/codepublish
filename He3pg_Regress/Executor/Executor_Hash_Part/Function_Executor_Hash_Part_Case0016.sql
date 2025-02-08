-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试变长参数语法（类型不匹配）
SELECT satisfies_hash_partition('mchash'::regclass, 2, 1, variadic array[1,2]::int[]);
-- 预期失败：分区键类型不匹配
-- 错误：
--  ERROR:  column 2 of the partition key has type "text", but supplied value is of type "integer"