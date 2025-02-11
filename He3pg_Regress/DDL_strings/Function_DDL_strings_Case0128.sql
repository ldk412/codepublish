-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 set_byte 函数，成功
SELECT set_byte('\x1234567890abcdef00'::bytea, 7, 11);
-- 预期结果：
-- 0x1234567890ABCD0B00