-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 并行迭代，预期成功

SELECT generate_series(1, 3), generate_series(3, 5);