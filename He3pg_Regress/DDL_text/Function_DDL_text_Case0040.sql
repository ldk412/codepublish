-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数失败的情况，预期失败
select format('INSERT INTO %I VALUES(%L,%L)', NULL, 10, 'Hello');
-- ERROR: null values cannot be formatted as an SQL identifier