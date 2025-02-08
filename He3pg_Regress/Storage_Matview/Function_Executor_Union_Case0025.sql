-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建表
CREATE TABLE mvtest_v AS SELECT generate_series(1,10) AS a;
-- 创建物化视图
CREATE MATERIALIZED VIEW mvtest_mv_v AS SELECT a FROM mvtest_v WHERE a <= 5;
-- 删除表中与物化视图匹配的行
DELETE FROM mvtest_v WHERE EXISTS ( SELECT * FROM mvtest_mv_v WHERE mvtest_mv_v.a = mvtest_v.a );
-- 查询结果
SELECT * FROM mvtest_v;
-- 结果：
--  a
-- ----
--  6
--  7
--  8
--  9
-- 10
-- (5 rows)
SELECT * FROM mvtest_mv_v;
-- 结果：
--  a
-- ---
--  1
--  2
--  3
--  4
--  5
-- (5 rows)
-- 清理
DROP TABLE mvtest_v CASCADE;
-- 预期：级联删除物化视图
-- 提示：
--  NOTICE:  drop cascades to materialized view mvtest_mv_v