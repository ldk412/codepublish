-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format(NULL);
-- 预期结果：
-- format
-- --------
--
-- (1 row)