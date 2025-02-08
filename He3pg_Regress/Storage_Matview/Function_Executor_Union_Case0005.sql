-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang
-- 创建基于普通视图的物化视图
EXPLAIN (costs off)
  CREATE MATERIALIZED VIEW mvtest_tvm AS SELECT * FROM mvtest_tv ORDER BY type;
CREATE MATERIALIZED VIEW mvtest_tvm AS SELECT * FROM mvtest_tv ORDER BY type;
-- 查询物化视图
SELECT * FROM mvtest_tvm;
-- 预期：成功创建物化视图并查询到结果
-- 结果：
--  type | totamt
-- ------+--------
--  x    |      5
--  y    |     12
--  z    |     11
-- (3 rows)

-- 清理环境
-- DROP MATERIALIZED VIEW mvtest_tvm CASCADE;
-- DROP VIEW mvtest_tv CASCADE;