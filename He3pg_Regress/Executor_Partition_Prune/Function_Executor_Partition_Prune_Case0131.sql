-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 准备查询计划，预期成功
prepare ab_q5 (int, int, int) as
select avg(a) from ab where a in($1,$2,$3) and b < 4;