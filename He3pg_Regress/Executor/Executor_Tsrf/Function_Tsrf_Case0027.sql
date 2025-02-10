-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 排序和分组，预期成功
SELECT few.dataa, count(*), min(id), max(id), generate_series(1,3) FROM few GROUP BY few.dataa ORDER BY 5, 1;