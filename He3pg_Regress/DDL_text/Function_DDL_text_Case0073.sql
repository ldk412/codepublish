-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('>>%10L<<', NULL);
-- 预期结果：
-- format
-- ----------------
--  >>      NULL<<
-- (1 row)