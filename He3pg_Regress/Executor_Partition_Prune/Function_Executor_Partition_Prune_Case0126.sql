-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试使用稳定函数的运行时分区裁剪，预期成功
-- 确保裁剪不会在表达式中包含变量时发生
explain (analyze, costs off, summary off, timing off) select * from list_part where a = list_part_fn(1) + a;