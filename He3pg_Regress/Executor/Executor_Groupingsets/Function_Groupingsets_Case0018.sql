-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 函数依赖列的 GROUPING 查询，预期成功

SELECT a, b, grouping(a, b, c)
FROM gstest3
GROUP BY GROUPING SETS ((a, b), (a, c));