-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的 set_byte 参数，失败
SELECT set_byte('\x1234567890abcdef00'::bytea, 99, 11);
-- ERROR: index 99 out of valid range, 0..8