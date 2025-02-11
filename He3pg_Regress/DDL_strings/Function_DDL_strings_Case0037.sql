-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试无效的 get_byte 参数，失败
SELECT get_byte('\x1234567890abcdef00'::bytea, 99);
-- ERROR: index 99 out of valid range, 0..8
