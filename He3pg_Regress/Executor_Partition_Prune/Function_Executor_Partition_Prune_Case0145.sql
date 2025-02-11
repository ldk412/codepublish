-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试运行时分区裁剪，预期成功
explain (analyze, costs off, summary off, timing off)
select * from (select * from ab where a = 1 union all (values(10,5)) union all select * from ab) ab where b = (select 1);