-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang
-- 创建基于普通视图的物化视图（mvtest_tvm上一条用例被切换到新模式了）
EXPLAIN (costs off)
CREATE MATERIALIZED VIEW mvtest_tvm AS SELECT * FROM mvtest_tv ORDER BY type;
CREATE MATERIALIZED VIEW mvtest_tvm AS SELECT * FROM mvtest_tv ORDER BY type;
-- 修改基础表数据
INSERT INTO mvtest_t VALUES (6, 'z', 13);
-- 查询未刷新的物化视图
SELECT * FROM mvtest_tm ORDER BY type;
SELECT * FROM mvtest_tvm ORDER BY type;
-- 预期：物化视图未刷新，数据未更新
-- 结果：
--  type | totamt
-- ------+--------
--  x    |      5
--  y    |     12
--  z    |     11
-- (3 rows)
-- 刷新物化视图
REFRESH MATERIALIZED VIEW CONCURRENTLY mvtest_tm;
REFRESH MATERIALIZED VIEW mvtest_tvm;
-- 查询刷新后的物化视图
SELECT * FROM mvtest_tm ORDER BY type;
SELECT * FROM mvtest_tvm ORDER BY type;
-- 预期：刷新后物化视图数据与基础表一致
-- 结果：
--  type | totamt
-- ------+--------
--  x    |      5
--  y    |     12
--  z    |     24
-- (3 rows)