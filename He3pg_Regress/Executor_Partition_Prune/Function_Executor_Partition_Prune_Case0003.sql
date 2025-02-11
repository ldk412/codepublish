-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询分区表（范围条件，包含边界），预期成功
explain (costs off) select * from lp where a > 'a' and a <= 'd';