-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
--用例描述：测试在空表上使用GROUPING SETS时的行为（全局汇总）。
DROP TABLE IF EXISTS gstest_empty;
CREATE TEMP TABLE gstest_empty (a INTEGER, b INTEGER, v INTEGER);
-- 空表的处理（全局汇总）
select sum(v), count(*) from gstest_empty group by grouping sets ((),(),());
--预期结果：查询返回1行结果，包含全局汇总信息。