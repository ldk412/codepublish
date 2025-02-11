-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 执行查询 5 次，以允许选择通用计划，预期成功
execute ab_q1 (1, 8, 3);
execute ab_q1 (1, 8, 3);
execute ab_q1 (1, 8, 3);
execute ab_q1 (1, 8, 3);
execute ab_q1 (1, 8, 3);