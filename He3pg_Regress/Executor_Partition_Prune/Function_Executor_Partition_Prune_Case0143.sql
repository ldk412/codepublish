-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试运行时分区裁剪，预期成功
explain (analyze, costs off, summary off, timing off)
select * from ab where a = (select max(a) from lprt_a) and b = (select max(a)-1 from lprt_a);