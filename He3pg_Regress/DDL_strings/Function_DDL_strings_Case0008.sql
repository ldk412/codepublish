-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的 bytea 数据类型，失败
 SELECT E'\\xDeAdBeE'::bytea;
-- ERROR: invalid hexadecimal data: odd number of digits
