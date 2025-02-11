-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 解释查询计划，预期成功
explain (analyze, costs off, summary off, timing off) execute part_abc_q1 (1, 2, 3);