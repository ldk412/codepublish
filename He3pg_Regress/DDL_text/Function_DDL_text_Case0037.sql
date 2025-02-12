-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('%s%s%s','Hello', NULL,'World');
-- 预期结果：
-- format
-- ------------
--  HelloWorld
-- (1 row)
