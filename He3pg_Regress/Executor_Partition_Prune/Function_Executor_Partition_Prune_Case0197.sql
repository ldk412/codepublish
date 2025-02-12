-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的运行时分区裁剪，预期成功
explain (analyze, costs off, summary off, timing off)
select * from boolp where a = (select value from boolvalues where not value);