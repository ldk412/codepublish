-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 TRIM 函数，成功
SELECT TRIM(BOTH 'x' FROM 'xxxxxsome Xsxxxxx') = 'some Xs' AS "some Xs";
-- 预期结果：
-- true