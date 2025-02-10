-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 允许非顶层的 tSRF，预期成功
SELECT int4mul(generate_series(1, 2), 10);
SELECT generate_series(1, 3) IS DISTINCT FROM 2;