-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数失败的情况，预期失败
select format('%1$1', 1);
-- ERROR: unterminated format() type specifier