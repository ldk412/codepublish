-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRF 在排序中引用，预期成功
SELECT few.id, generate_series(1,3) g FROM few ORDER BY id, g DESC;
SELECT few.id, generate_series(1,3) g FROM few ORDER BY id, generate_series(1,3) DESC;