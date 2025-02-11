-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的 split_part 参数，失败
SELECT split_part('joeuser@mydatabase','@',0) AS "an error";
-- ERROR: field position must not be zero