-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试在 standard_conforming_strings=off 时使用 Unicode 转义，成功
SET standard_conforming_strings TO off;
SELECT 'tricky' AS U&"\" UESCAPE '!';
-- 预期结果：
-- tricky
