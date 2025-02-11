-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 reverse 函数，成功
SELECT reverse('abcde');
-- 预期结果：
-- reverse
-- ---------
--  edcba
-- (1 row)