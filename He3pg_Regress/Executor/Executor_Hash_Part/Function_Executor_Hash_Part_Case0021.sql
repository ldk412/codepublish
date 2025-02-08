-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang 
-- 测试变长参数语法（参数类型错误）
SELECT satisfies_hash_partition('mcinthash'::regclass, 4, 0, variadic array[now(), now()]);
-- 预期失败：分区键类型不匹配
-- 错误：
--  ERROR:  column 1 of the partition key has type "integer", but supplied value is of type "timestamp with time zone"