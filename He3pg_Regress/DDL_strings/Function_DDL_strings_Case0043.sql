-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试在 standard_conforming_strings=off 时使用 Unicode 转义，失败
SET standard_conforming_strings TO off;
SELECT U&'d!0061t\+000061' UESCAPE '!' AS U&"d*0061t\+000061" UESCAPE '*';
-- ERROR: unsafe use of string constant with Unicode escapes