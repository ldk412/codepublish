-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询分区表（空值条件），预期成功
explain (costs off) select * from lp where a is null;