-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRFs 不允许在独立的 VALUES 中使用（这可能是一个错误？），预期失败
VALUES (1, generate_series(1, 2));