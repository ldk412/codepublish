-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试分区表的不等于操作查询计划（嵌套分区），预期成功
explain (costs off) select * from rlp where a = 15 and b <> 'ab' and b <> 'cd' and b <> 'xy' and b is not null;