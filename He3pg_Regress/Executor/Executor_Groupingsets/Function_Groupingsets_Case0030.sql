-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
--用例描述：测试在空表上使用GROUPING SETS时的行为（1行）。
DROP TABLE IF EXISTS gstest_empty;
CREATE TEMP TABLE gstest_empty (a INTEGER, b INTEGER, v INTEGER);
-- 空表的处理（1行）
select a, b, sum(v), count(*) from gstest_empty group by grouping sets ((a,b),());
--预期结果：查询返回1行结果，包含汇总信息。