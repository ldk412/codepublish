-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat_ws 函数的变长参数，成功
SELECT concat_ws(',', variadic array[1,2,3]);
-- 预期结果：
-- concat_ws
-- -----------
--  1,2,3
-- (1 row)