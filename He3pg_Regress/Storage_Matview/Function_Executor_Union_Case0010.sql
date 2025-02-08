-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 查询未刷新的嵌套物化视图
EXPLAIN (costs off)
  SELECT * FROM mvtest_tmm;
EXPLAIN (costs off)
  SELECT * FROM mvtest_tvmm;
EXPLAIN (costs off)
  SELECT * FROM mvtest_tvvm;
SELECT * FROM mvtest_tmm;
SELECT * FROM mvtest_tvmm;
SELECT * FROM mvtest_tvvm;
-- 预期：查询嵌套物化视图
-- 结果：
--  grandtot
-- ----------
--        28
-- (1 row)
-- 刷新嵌套物化视图
REFRESH MATERIALIZED VIEW mvtest_tmm;
-- 预期：成功刷新
REFRESH MATERIALIZED VIEW CONCURRENTLY mvtest_tvmm;
-- 预期：失败，因为没有唯一索引
-- 错误：
--  ERROR:  cannot refresh materialized view "public.mvtest_tvmm" concurrently
--  HINT:  Create a unique index with no WHERE clause on one or more columns of the materialized view.
REFRESH MATERIALIZED VIEW mvtest_tvmm;
REFRESH MATERIALIZED VIEW mvtest_tvvm;
-- 预期：成功刷新
-- 查询刷新后的嵌套物化视图
EXPLAIN (costs off)
  SELECT * FROM mvtest_tmm;
EXPLAIN (costs off)
  SELECT * FROM mvtest_tvmm;
EXPLAIN (costs off)
  SELECT * FROM mvtest_tvvm;
SELECT * FROM mvtest_tmm;
SELECT * FROM mvtest_tvmm;
SELECT * FROM mvtest_tvvm;
-- 预期：刷新后嵌套物化视图数据与基础表一致
-- 结果：
--  grandtot
-- ----------
--        41
-- (1 row)