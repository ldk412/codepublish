-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- LIMIT / OFFSET 在 SRF 评估之后评估，预期成功
SELECT a, generate_series(1, 2) FROM (VALUES (1), (2), (3)) r(a) LIMIT 2 OFFSET 2;