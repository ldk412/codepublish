-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试并行追加查询，预期成功
select explain_parallel_append('select count(*) from ab where (a = (select 1) or a = (select 3)) and b = 2');