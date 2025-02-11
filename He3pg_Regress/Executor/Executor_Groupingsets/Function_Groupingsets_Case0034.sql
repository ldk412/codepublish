-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
--用例描述：测试在空表上使用GROUPING SETS时的行为（全局汇总），查看执行计划。
DROP TABLE IF EXISTS gstest_empty;
CREATE TEMP TABLE gstest_empty (a INTEGER, b INTEGER, v INTEGER);
-- 空表的处理（全局汇总，带EXPLAIN）
explain (costs off)
  select sum(v), count(*) from gstest_empty group by grouping sets ((),(),());
--预期结果：查询返回1行结果，包含全局汇总信息。执行计划显示查询逻辑。