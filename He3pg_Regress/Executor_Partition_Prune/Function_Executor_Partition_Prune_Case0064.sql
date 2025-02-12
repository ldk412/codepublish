-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的等于任意值（NULL数组）查询计划，预期失败
explain (costs off) select * from coercepart where a = any (null::text[]);