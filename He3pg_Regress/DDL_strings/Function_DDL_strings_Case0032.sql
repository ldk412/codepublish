-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 SHA-2 函数，成功
SET bytea_output TO hex;
SELECT sha224('');
-- 预期结果：
-- 0xD14A028C2A3A2BC9476102BB288234C415A2B01F828EA62AC5B3E42F
