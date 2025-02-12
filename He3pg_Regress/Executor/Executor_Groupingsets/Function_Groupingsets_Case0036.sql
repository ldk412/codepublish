-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
--用例描述：测试在分组时，功能依赖列是否被正确处理，查看执行计划。
DROP TABLE IF EXISTS gstest_empty;
CREATE TEMP TABLE gstest_empty (a INTEGER, b INTEGER, v INTEGER);
-- 功能依赖列的处理（带EXPLAIN）
explain (costs off)
  select a, d, grouping(a,b,c)
    from gstest3
   group by grouping sets ((a,b), (a,c));
--预期结果：查询能够正常执行，且功能依赖列d不会被错误地置为NULL。执行计划显示查询逻辑。