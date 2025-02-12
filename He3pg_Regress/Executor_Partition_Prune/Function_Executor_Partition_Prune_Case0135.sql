-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试运行时分区裁剪，预期成功
-- 尝试一些值不属于任何分区的参数
select explain_parallel_append('execute ab_q5 (33, 44, 55)');