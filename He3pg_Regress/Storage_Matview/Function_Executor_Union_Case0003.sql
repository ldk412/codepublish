-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang
-- 创建基础表
-- drop table if exists mvtest_t;
-- CREATE TABLE mvtest_t (id int NOT NULL PRIMARY KEY, type text NOT NULL, amt numeric NOT NULL);
-- 创建未初始化的物化视图
EXPLAIN (costs off)
  CREATE MATERIALIZED VIEW mvtest_tm AS SELECT type, sum(amt) AS totamt FROM mvtest_t GROUP BY type WITH NO DATA;
CREATE MATERIALIZED VIEW mvtest_tm AS SELECT type, sum(amt) AS totamt FROM mvtest_t GROUP BY type WITH NO DATA;
-- 检查物化视图是否为空
SELECT relispopulated FROM pg_class WHERE oid = 'mvtest_tm'::regclass;
-- 查询物化视图（应为空）
SELECT * FROM mvtest_tm ORDER BY type;
-- 预期：物化视图未初始化，查询时会报错
-- 错误：
--  ERROR:  materialized view "mvtest_tm" has not been populated
--  HINT:  Use the REFRESH MATERIALIZED VIEW command.
-- 刷新物化视图
REFRESH MATERIALIZED VIEW mvtest_tm;
-- 检查物化视图是否已填充
SELECT relispopulated FROM pg_class WHERE oid = 'mvtest_tm'::regclass;
-- 查询物化视图
SELECT * FROM mvtest_tm ORDER BY type;
-- 预期：成功刷新物化视图，查询到结果
-- 结果：
--  type | totamt
-- ------+--------
--  x    |      5
--  y    |     12
--  z    |     11
-- (3 rows)

-- 清理环境
DROP MATERIALIZED VIEW mvtest_tm CASCADE;