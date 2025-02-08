-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 测试WITH NO DATA选项的计划行为
-- CREATE MATERIALIZED VIEW mvtest_error AS SELECT 1/0 AS x; -- 预期失败：除以零
-- 错误：
--  ERROR:  division by zero
CREATE MATERIALIZED VIEW mvtest_error AS SELECT 1/0 AS x WITH NO DATA; -- 预期成功
-- 刷新物化视图
-- REFRESH MATERIALIZED VIEW mvtest_error; -- 预期失败：除以零
-- 错误：
--  ERROR:  division by zero
DROP MATERIALIZED VIEW mvtest_error;
-- 预期：成功删除物化视图