-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 SHA-2 函数，成功
SET bytea_output TO hex;
SELECT sha256('The quick brown fox jumps over the lazy dog.');
-- 预期结果：
-- 0xEF537F25C895BFA782526529A9B63D97AA631564D5D789C2B765448C8635FB6C