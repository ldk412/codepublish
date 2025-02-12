-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 replace 函数，成功
SELECT replace('abcdef', 'de', '45') AS "abc45f";
-- 预期结果：
-- abc45f
