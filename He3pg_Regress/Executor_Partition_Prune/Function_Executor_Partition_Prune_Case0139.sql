-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 插入数据并测试运行时分区裁剪，预期成功
insert into lprt_a values(3),(3);
select explain_parallel_append('select avg(ab.a) from ab inner join lprt_a a on ab.a = a.a where a.a in(1, 0, 3)');