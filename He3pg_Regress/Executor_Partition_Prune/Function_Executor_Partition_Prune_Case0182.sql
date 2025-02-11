-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的运行时分区裁剪，预期成功
-- timestamp < timestamptz 比较是稳定的，但不是不可变的
explain (analyze, costs off, summary off, timing off)
select * from stable_qual_pruning where a < '2000-02-01'::timestamptz;