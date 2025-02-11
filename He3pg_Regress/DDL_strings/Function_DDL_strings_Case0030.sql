-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 to_hex 函数，成功
SELECT to_hex(256*256*256 - 1) AS "ffffff";
-- 预期结果：
-- ffffff
