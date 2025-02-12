-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询分区表（不等于多个值，使用 NOT IN），预期成功
explain (costs off) select * from lp where a not in ('a', 'd');