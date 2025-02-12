-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的等于任意值（包含NULL）查询计划，预期成功
explain (costs off) select * from coercepart where a = any ('{ab,null}');