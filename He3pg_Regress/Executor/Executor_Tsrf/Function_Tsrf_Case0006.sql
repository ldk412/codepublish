-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 不同行数的并行迭代，预期成功
SELECT generate_series(1, 2), generate_series(1, 4);