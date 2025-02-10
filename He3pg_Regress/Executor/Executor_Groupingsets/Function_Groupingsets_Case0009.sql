-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 带有不同排序的 ROLLUP 查询，预期成功
SELECT a, b, grouping(a, b), sum(v), count(*), max(v)
FROM gstest1 GROUP BY ROLLUP (a, b) ORDER BY b DESC, a;