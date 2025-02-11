-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询分区表（等值条件，交换条件顺序），预期成功
explain (costs off) select * from lp where 'a' = a;	/* commuted */