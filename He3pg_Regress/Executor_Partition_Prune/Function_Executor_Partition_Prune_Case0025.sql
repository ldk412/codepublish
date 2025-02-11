-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（大于条件 + 等值条件），预期成功
explain (costs off) select * from rlp where a > 15 and b = 'ab';