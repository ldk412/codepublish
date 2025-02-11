-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 禁用索引仅扫描，预期成功
set enable_indexonlyscan = off;