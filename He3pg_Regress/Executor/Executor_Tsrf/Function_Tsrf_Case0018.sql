-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- ORDER BY 增加结果行数，预期成功
SELECT few.id FROM few ORDER BY id, generate_series(1,3) DESC;