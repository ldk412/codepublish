-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 准备查询计划，预期成功
prepare ab_q2 (int, int) as
select a from ab where a between $1 and $2 and b < (select 3);