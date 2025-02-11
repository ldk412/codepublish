-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数失败的情况，预期失败
select format('%*0$s', 'Hello');
-- ERROR: format specifies argument 0, but arguments are numbered from 1