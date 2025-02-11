-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的不等于操作查询计划（多个值），预期成功
explain (costs off) select * from rp where a <> 1 and a <> 2;