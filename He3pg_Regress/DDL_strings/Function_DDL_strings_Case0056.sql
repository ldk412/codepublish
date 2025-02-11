-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的 bytea 数据类型，失败
 SELECT E'De\\678dBeEf'::bytea;
-- ERROR: invalid input syntax for type bytea