-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 encode  函数，成功
SELECT encode('\x1234567890abcdef00', 'hex');
-- 预期结果：
-- 1234567890abcdef00