-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的 Unicode 转义，失败
SELECT U&'wrong: +0061' UESCAPE '+';
-- ERROR: invalid Unicode escape character at or near "+'"