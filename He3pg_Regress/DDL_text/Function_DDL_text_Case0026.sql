-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat 函数的变长参数，成功
SELECT concat(variadic '{}'::int[]) = '';
-- 预期结果：
-- ?column?
-- ----------
--  true
-- (1 row)