-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 带有连接的 GROUPING SETS 查询，预期成功
SELECT t1.a, t2.b, grouping(t1.a, t2.b), sum(t1.v), max(t2.a)
FROM gstest1 t1 JOIN gstest2 t2 ON (t1.a = t2.a)
GROUP BY GROUPING SETS ((t1.a, t2.b), ());