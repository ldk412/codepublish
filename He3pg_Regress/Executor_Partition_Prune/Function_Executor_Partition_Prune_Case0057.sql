-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的查询计划，预期成功
explain (costs off) select * from coercepart where a in ('ab', to_char(125, '999'));