-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询布尔范围分区表的查询计划，预期成功
explain (costs off) select * from boolrangep where not a and not b and c = 25;