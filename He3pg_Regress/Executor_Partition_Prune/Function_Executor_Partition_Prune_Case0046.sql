-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（复杂条件），预期成功
explain (costs off) select * from rlp where (a = 1 and a = 3) or (a > 1 and a = 15);