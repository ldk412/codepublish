-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 split_part 函数，成功
SELECT split_part('joeuser@mydatabase','@',2) AS "mydatabase";
-- 预期结果：
-- mydatabase
