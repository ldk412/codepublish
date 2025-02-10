-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 空输入的 GROUPING SETS 查询，预期成功
SELECT a, b, sum(v), count(*) FROM gstest_empty GROUP BY GROUPING SETS ((a, b), a);