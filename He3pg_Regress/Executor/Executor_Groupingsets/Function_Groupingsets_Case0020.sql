-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 带有不可哈希列的 ROLLUP 查询，预期失败
SELECT count(*) FROM gstest4 GROUP BY ROLLUP (unhashable_col, unsortable_col);