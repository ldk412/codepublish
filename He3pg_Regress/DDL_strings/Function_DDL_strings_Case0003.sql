-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 Unicode 转义，成功
SET standard_conforming_strings TO on;
SELECT U&'d\0061t\+000061' AS U&"d\0061t\+000061";
-- 预期结果：
-- data