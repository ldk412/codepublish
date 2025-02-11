-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 SHA-2 函数，成功
SET bytea_output TO hex;
SELECT sha224('The quick brown fox jumps over the lazy dog.');
-- 预期结果：
-- 0x619CBA8E8E05826E9B8C519C0A5C68F4FB653E8A3D8AA04BB2C8CD4C
