-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的查询，预期成功
-- 确保评估为 NULL 的参数正确裁剪掉所有分区
explain (analyze, costs off, summary off, timing off)
select * from listp where a = (select null::int);