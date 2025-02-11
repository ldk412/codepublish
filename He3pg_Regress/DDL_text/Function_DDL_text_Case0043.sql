-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数失败的情况，预期失败
select format('%1$s %4$s', 1, 2, 3);
-- ERROR: too few arguments for format()