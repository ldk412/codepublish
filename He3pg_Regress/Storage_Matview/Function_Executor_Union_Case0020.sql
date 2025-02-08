-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建未初始化的物化视图
CREATE MATERIALIZED VIEW mvtest_mv1 AS SELECT 1 AS col1 WITH NO DATA;
-- 创建基于未初始化物化视图的物化视图
CREATE MATERIALIZED VIEW mvtest_mv2 AS SELECT * FROM mvtest_mv1
  WHERE col1 = (SELECT LEAST(col1) FROM mvtest_mv1) WITH NO DATA;
-- 清理
DROP MATERIALIZED VIEW mvtest_mv1 CASCADE;
-- 预期：级联删除所有依赖对象
-- 提示：
--  NOTICE:  drop cascades to materialized view mvtest_mv2