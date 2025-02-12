-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的不等于操作查询计划（字符串类型，包含NULL），预期成功
explain (costs off) select * from lp where a <> 'a' and a is null;