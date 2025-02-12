-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 get_bit  函数，成功
SELECT get_bit('\x1234567890abcdef00'::bytea, 43);
-- 预期结果：
-- 1
