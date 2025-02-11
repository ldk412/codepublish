-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（或条件），预期成功
explain (costs off) select * from rlp where a < 1 or (a > 20 and a < 25);