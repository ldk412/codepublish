-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的正则表达式匹配多个值查询计划，预期成功
explain (costs off) select * from coercepart where a ~ any ('{ab,bc}');