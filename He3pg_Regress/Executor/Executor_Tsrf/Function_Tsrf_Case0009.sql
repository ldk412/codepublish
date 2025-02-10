-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 两个 SRF 参数，预期成功
SELECT generate_series(generate_series(1, 3), generate_series(2, 4));