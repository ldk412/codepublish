-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat 函数的变长参数，成功
SELECT concat(variadic array[1,2,3]);
-- 预期结果：
-- concat
-- --------
--  123
-- (1 row)