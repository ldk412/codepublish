-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试无匹配分区的情况，预期成功
-- 一个子计划将保留在这种情况下，但它不应该被执行
explain (analyze, costs off, summary off, timing off)  execute q1 (0,0);