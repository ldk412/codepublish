-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 解释查询计划，预期成功
-- 两个分区被 IN 子句允许，但一个被 <> 子句排除
explain (analyze, costs off, summary off, timing off)  execute q1 (1,2,2,0);