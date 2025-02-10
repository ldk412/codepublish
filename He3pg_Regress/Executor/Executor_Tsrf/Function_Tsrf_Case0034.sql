-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRFs 不允许在 UPDATE 中使用（曾经允许过，但这是无意义的），预期失败
UPDATE fewmore SET data = generate_series(4, 9);