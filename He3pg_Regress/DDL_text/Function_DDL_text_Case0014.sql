-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat_ws 函数，成功
SELECT concat_ws(',',10,20,null,30);
-- 预期结果：
-- concat_ws
-- -----------
--  10,20,30
-- (1 row)