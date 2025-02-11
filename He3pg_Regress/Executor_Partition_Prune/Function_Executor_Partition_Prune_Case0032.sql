-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（空值条件），预期成功
explain (costs off) select * from rlp where a is null;