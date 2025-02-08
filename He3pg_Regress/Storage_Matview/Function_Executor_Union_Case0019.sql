-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建表
CREATE TABLE mvtest_foo(a, b, c) AS VALUES(1, 2, 3);
-- 创建物化视图
CREATE MATERIALIZED VIEW mvtest_mv AS SELECT * FROM mvtest_foo;
-- 创建多个唯一索引
CREATE UNIQUE INDEX ON mvtest_mv (a);
CREATE UNIQUE INDEX ON mvtest_mv (b);
CREATE UNIQUE INDEX on mvtest_mv (c);
-- 插入数据
INSERT INTO mvtest_foo VALUES(2, 3, 4);
INSERT INTO mvtest_foo VALUES(3, 4, 5);
-- 刷新物化视图
REFRESH MATERIALIZED VIEW mvtest_mv;
REFRESH MATERIALIZED VIEW CONCURRENTLY mvtest_mv;
-- 预期：成功刷新物化视图
-- 清理
DROP TABLE mvtest_foo CASCADE;
-- 预期：级联删除物化视图
-- 提示：
--  NOTICE:  drop cascades to materialized view mvtest_mv