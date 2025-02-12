-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 quote_literal 函数，成功
SELECT quote_literal(e'\\');
-- 预期结果：
-- quote_literal
-- ---------------
--  E'\\'
-- (1 row)
