-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat 函数的变长参数返回 NULL 的情况，成功
SELECT concat(variadic NULL::int[]) is NULL;
-- 预期结果：
-- ?column?
-- ----------
--  true
-- (1 row)