-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 带有排序和窗口函数的查询，预期成功
SELECT a, b, sum(c), sum(sum(c)) OVER (ORDER BY a, b) AS rsum
FROM gstest2 GROUP BY ROLLUP (a, b) ORDER BY rsum, a, b;