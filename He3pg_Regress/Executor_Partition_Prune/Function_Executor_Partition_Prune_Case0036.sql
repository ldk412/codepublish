-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询范围分区表（小于等于条件，范围覆盖多个分区），预期成功
explain (costs off) select * from rlp where a <= 31;