-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 set_bit 函数，成功
SELECT set_bit('\x1234567890abcdef00'::bytea, 43, 0);
-- 预期结果：
-- 0x1234567890A3CDEF00