-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- HAVING 子句，预期成功
SELECT dataa, generate_series(1,1), count(*) FROM few GROUP BY 1 HAVING count(*) > 1;
SELECT dataa, generate_series(1,1), count(*) FROM few GROUP BY 1, 2 HAVING count(*) > 1;