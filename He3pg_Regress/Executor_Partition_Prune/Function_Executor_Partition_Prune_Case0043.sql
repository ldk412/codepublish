-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（冗余条件），预期失败
explain (costs off) select * from rlp where a > 1 and a = 10;	/* only default */