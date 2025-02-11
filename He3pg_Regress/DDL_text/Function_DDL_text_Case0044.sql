-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数失败的情况，预期失败
select format('%1$s %13$s', 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12);
-- ERROR: too few arguments for format()