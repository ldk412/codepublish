-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 quote_literal 函数，成功
SELECT quote_literal('');
-- 预期结果：
-- quote_literal
-- ---------------
--  ''
-- (1 row)