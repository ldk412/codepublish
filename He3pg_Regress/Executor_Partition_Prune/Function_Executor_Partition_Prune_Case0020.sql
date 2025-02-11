-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（等于条件，显式类型转换为 numeric），预期失败
explain (costs off) select * from rlp where a = 1::numeric;		/* no pruning */