-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 函数 RTE 中的 SRF 必须在顶层，预期失败
SELECT * FROM int4mul(generate_series(1, 2), 10);