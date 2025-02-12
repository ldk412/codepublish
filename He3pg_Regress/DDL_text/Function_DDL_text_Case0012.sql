-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat_ws 函数，成功
SELECT concat_ws('#','one');
-- 预期结果：
-- concat_ws
-- -----------
--  one
-- (1 row)