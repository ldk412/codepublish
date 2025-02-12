-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3
--用例描述：测试在空表上使用GROUPING SETS时的行为（0行），查看执行计划。
DROP TABLE IF EXISTS gstest_empty;
CREATE TEMP TABLE gstest_empty (a INTEGER, b INTEGER, v INTEGER);
-- 空表的处理（0行，带EXPLAIN）
explain (costs off)
  select a, b, sum(v), count(*) from gstest_empty group by grouping sets ((a,b),a);
--预期结果：查询返回空结果集，但不会报错。执行计划显示查询逻辑。