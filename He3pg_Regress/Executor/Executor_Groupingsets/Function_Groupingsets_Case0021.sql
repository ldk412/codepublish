-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3
-- 简单的哈希 ROLLUP 查询，预期成功
SELECT a, b, grouping(a, b), sum(v), count(*), max(v)
FROM gstest1 GROUP BY GROUPING SETS ((a), (b)) ORDER BY 3, 1, 2;
explain (costs off) select a, b, grouping(a,b), sum(v), count(*), max(v)
                    from gstest1 group by grouping sets ((a),(b)) order by 3,1,2;

select a, b, grouping(a,b), sum(v), count(*), max(v)
from gstest1 group by cube(a,b) order by 3,1,2;
explain (costs off) select a, b, grouping(a,b), sum(v), count(*), max(v)
                    from gstest1 group by cube(a,b) order by 3,1,2;