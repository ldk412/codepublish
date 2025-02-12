-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（范围条件，覆盖多个分区），预期成功
explain (costs off) select * from rlp where a > 1 and a >=15;	/* rlp3 onwards, including default */