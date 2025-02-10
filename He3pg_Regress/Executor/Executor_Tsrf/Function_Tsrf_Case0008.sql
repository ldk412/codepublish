-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- FROM 子句中的 SRF 参数，预期失败
SELECT * FROM generate_series(1, generate_series(1, 3));