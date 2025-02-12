-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 get_byte 函数，成功
SELECT get_byte('\x1234567890abcdef00'::bytea, 3);
-- 预期结果：
-- 120
