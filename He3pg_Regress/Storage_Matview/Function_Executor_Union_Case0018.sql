-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建表
CREATE TABLE mvtest_foo(a, b) AS VALUES(1, 10);
-- 创建物化视图
CREATE MATERIALIZED VIEW mvtest_mv AS SELECT * FROM mvtest_foo;
-- 创建唯一索引
CREATE UNIQUE INDEX ON mvtest_mv(a);
-- 插入重复数据
INSERT INTO mvtest_foo SELECT * FROM mvtest_foo;
-- 刷新物化视图
REFRESH MATERIALIZED VIEW mvtest_mv; -- 预期失败：唯一索引冲突
-- 错误：
--  ERROR:  could not create unique index "mvtest_mv_a_idx"
--  DETAIL:  Key (a)=(1) is duplicated.
-- 刷新物化视图（并发）
REFRESH MATERIALIZED VIEW CONCURRENTLY mvtest_mv; -- 预期失败：唯一索引冲突
-- 错误：
--  ERROR:  new data for materialized view "mvtest_mv" contains duplicate rows without any null columns
--  DETAIL:  Row: (1,10)
-- 清理
DROP TABLE mvtest_foo CASCADE;
-- 预期：级联删除物化视图
-- 提示：
--  NOTICE:  drop cascades to materialized view mvtest_mv