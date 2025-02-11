-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 解释查询计划，预期成功
select explain_parallel_append('execute ab_q5 (2, 3, 3)');