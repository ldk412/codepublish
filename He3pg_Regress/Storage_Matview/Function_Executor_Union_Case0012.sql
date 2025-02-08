-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 测试禁止的选项组合
REFRESH MATERIALIZED VIEW CONCURRENTLY mvtest_tvmm WITH NO DATA; -- 预期失败：禁止的选项组合
-- 错误：
--  ERROR:  CONCURRENTLY and WITH NO DATA options cannot be used together