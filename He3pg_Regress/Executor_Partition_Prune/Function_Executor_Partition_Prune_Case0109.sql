-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 准备查询计划，预期成功
prepare ab_q1 (int, int, int) as
select * from ab where a between $1 and $2 and b <= $3;