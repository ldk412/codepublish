-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat 函数，成功
SELECT concat('one');
-- 预期结果：
-- concat
-- --------
--  one
-- (1 row)