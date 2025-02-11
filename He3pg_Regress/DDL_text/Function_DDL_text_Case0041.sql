-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 format 函数，成功
SELECT format('%1$s %3$s', 1, 2, 3);
-- 预期结果：
-- format
-- --------
--  1 3
-- (1 row)