-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试字符串拼接，成功
SELECT 'unknown' || ' and unknown' AS "Concat unknown types";
-- 预期结果：
-- unknown and unknown