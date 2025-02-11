-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat_ws 函数的变长参数失败的情况，预期失败
select concat_ws(',', variadic 10);
-- ERROR: VARIADIC argument must be an array