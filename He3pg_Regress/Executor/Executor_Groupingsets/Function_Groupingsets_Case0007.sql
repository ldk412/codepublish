-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 简单的 ROLLUP 查询，预期成功
SET enable_hashagg = false;  -- 测试显式哈希

SELECT a, b, grouping(a, b), sum(v), count(*), max(v)
FROM gstest1 GROUP BY ROLLUP (a, b);