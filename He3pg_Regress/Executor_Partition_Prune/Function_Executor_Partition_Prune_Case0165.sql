-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 执行查询 5 次，以允许选择通用计划，预期成功
execute part_abc_q1 (1, 2, 3);
execute part_abc_q1 (1, 2, 3);
execute part_abc_q1 (1, 2, 3);
execute part_abc_q1 (1, 2, 3);
execute part_abc_q1 (1, 2, 3);