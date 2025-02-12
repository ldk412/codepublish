-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试其他字符串函数，成功
SET bytea_output TO escape;
SELECT btrim(E'\\000trim\\000'::bytea, E'\\000'::bytea);
-- 预期结果：
-- trim
