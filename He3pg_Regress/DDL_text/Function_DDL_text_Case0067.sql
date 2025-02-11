-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('>>%2$*1$L<<', 10, 'Hello');
-- 预期结果：
-- format
-- ----------------
--  >>   'Hello'<<
-- (1 row)