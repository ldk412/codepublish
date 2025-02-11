-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 bytea 数据类型，成功
SET bytea_output TO hex;
SELECT E'DeAdBeEf'::bytea;
-- 预期结果：
-- DeAdBeEf