-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询分区表（排序规则不匹配），预期失败
explain (costs off) select * from coll_pruning where a collate "POSIX" = 'a' collate "POSIX";