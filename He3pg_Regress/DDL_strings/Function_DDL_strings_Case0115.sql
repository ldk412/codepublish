-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 to_hex 函数，成功
SELECT to_hex(256::bigint*256::bigint*256::bigint*256::bigint - 1) AS "ffffffff";
-- 预期结果：
-- ffffffff