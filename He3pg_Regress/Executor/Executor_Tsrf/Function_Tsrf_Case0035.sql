-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRFs 不允许在 RETURNING 中使用，预期失败
INSERT INTO fewmore VALUES (1) RETURNING generate_series(1, 3);