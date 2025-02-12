-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 quote_literal 函数，成功
SELECT quote_literal('abc''');
-- 预期结果：
-- quote_literal
-- ---------------
--  'abc'''
-- (1 row)