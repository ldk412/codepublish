-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 准备查询计划，预期成功
prepare ab_q3 (int, int) as
select a from ab where b between $1 and $2 and a < (select 3);