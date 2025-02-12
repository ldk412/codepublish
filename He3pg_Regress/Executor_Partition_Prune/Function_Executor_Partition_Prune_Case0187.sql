-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的运行时分区裁剪，预期成功
explain (analyze, costs off, summary off, timing off)
select * from stable_qual_pruning
  where a = any(array['2000-02-01', '2010-01-01']::timestamptz[]);