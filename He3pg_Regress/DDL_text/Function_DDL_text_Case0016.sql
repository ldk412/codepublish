-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat_ws 函数返回 NULL 的情况，成功
SELECT concat_ws(NULL,10,20,null,30) is null;
-- 预期结果：
-- ?column?
-- ----------
--  true
-- (1 row)