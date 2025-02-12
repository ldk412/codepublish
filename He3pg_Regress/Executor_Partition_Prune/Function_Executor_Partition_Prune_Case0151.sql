-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 解释查询计划，预期成功
explain (analyze, costs off, summary off, timing off)
select * from tbl1 join tprt on tbl1.col1 = tprt.col1;