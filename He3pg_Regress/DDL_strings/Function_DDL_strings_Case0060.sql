-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 bytea 数据类型（escape 格式），成功
SET bytea_output TO escape;
SELECT E'De\\000dBeEf'::bytea;
-- 预期结果：
-- 0x4465006442654566
