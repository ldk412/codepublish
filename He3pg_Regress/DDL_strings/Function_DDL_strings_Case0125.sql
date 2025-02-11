-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 decode 函数，成功
SELECT decode('1234567890abcdef00', 'hex');
-- 预期结果：
-- 0x1234567890ABCDEF00