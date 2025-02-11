-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试 concat 函数，成功
SELECT concat(1,2,3,'hello',true, false, to_date('20100309','YYYYMMDD'));
-- 预期结果：
-- concat
-- ----------------------
--  123hellotf2010-03-09
-- (1 row)