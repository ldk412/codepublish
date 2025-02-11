-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat_ws 函数的变长参数，成功
SELECT concat_ws(',', variadic NULL::int[]);
-- 预期结果：
-- concat_ws
-- -----------
--
-- (1 row)