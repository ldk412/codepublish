-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3
-- 带有嵌套的 GROUPING SETS 查询，预期成功

SELECT sum(c) FROM gstest2
GROUP BY GROUPING SETS ((), GROUPING SETS ((), GROUPING SETS (())))
ORDER BY 1 DESC;