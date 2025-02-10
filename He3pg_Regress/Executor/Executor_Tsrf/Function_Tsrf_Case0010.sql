-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 嵌套 SRF，预期成功
explain (verbose, costs off)
SELECT generate_series(1, generate_series(1, 3)), generate_series(2, 4);
SELECT generate_series(1, generate_series(1, 3)), generate_series(2, 4);