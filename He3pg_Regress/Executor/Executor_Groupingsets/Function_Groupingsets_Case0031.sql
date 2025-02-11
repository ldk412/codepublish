-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
--用例描述：测试在空表上使用GROUPING SETS时的行为（3行）。
DROP TABLE IF EXISTS gstest_empty;
CREATE TEMP TABLE gstest_empty (a INTEGER, b INTEGER, v INTEGER);
-- 空表的处理（3行）
select a, b, sum(v), count(*) from gstest_empty group by grouping sets ((a,b),(),(),());
--预期结果：查询返回3行结果，包含不同级别的汇总信息。