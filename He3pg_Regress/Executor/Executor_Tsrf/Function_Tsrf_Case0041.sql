-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRFs 不允许在 LIMIT 中使用，预期失败
SELECT 1 LIMIT generate_series(1, 3);