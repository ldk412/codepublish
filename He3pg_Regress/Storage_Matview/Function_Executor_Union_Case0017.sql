-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建不使用基础表的视图
CREATE VIEW mvtest_vt1 AS SELECT 1 moo;
CREATE VIEW mvtest_vt2 AS SELECT moo, 2*moo FROM mvtest_vt1 UNION ALL SELECT moo, 3*moo FROM mvtest_vt1;
-- 查询视图
\d+ mvtest_vt2
-- 预期：成功创建视图并显示定义
-- 创建物化视图
CREATE MATERIALIZED VIEW mv_test2 AS SELECT moo, 2*moo FROM mvtest_vt2 UNION ALL SELECT moo, 3*moo FROM mvtest_vt2;
-- 查询物化视图
\d+ mv_test2
-- 预期：成功创建物化视图并显示定义
-- 清理
DROP VIEW mvtest_vt1 CASCADE;
-- 预期：级联删除所有依赖对象
-- 提示：
--  NOTICE:  drop cascades to 3 other objects
--  DETAIL:  drop cascades to view mvtest_vt2
--  drop cascades to materialized view mv_test2
--  drop cascades to materialized view mv_test3