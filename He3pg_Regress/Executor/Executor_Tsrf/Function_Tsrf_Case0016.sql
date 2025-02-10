-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRF 输出顺序，预期成功
SELECT few.id, generate_series(1,3) g FROM few ORDER BY id DESC;