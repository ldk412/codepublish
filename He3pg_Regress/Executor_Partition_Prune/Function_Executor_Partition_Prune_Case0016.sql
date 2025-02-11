-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（交换条件顺序），预期成功
explain (costs off) select * from rlp where 1 > a;	/* commuted */