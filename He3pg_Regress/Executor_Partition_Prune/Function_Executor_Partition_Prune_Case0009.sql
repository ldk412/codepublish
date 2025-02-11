-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询分区表（非空条件 + 或条件），预期成功
explain (costs off) select * from lp where a is not null and (a = 'a' or a = 'c');