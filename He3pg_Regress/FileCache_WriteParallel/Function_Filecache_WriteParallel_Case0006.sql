-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 6：验证创建物化视图的并行计划
-- 预期结果：成功
EXPLAIN (COSTS OFF) CREATE MATERIALIZED VIEW parallel_mat_view AS
    SELECT length(stringu1) FROM tenk1 GROUP BY length(stringu1);