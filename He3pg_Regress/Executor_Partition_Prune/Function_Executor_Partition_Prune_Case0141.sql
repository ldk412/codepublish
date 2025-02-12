-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 删除数据并测试运行时分区裁剪，预期成功
delete from lprt_a where a = 1;
select explain_parallel_append('select avg(ab.a) from ab inner join lprt_a a on ab.a = a.a where a.a in(1, 0, 0)');