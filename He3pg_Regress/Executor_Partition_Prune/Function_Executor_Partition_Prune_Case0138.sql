-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 确保在将嵌套循环参数改为表达式而不是普通参数时，裁剪的分区相同，预期成功
select explain_parallel_append('select avg(ab.a) from ab inner join lprt_a a on ab.a = a.a + 0 where a.a in(0, 0, 1)');