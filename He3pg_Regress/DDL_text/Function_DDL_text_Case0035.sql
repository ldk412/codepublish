-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数失败的情况，预期失败
select format('Hello %x', 20);
-- ERROR: unrecognized format() type specifier "x"