-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 SHA-2 函数，成功
SET bytea_output TO hex;
SELECT sha256('');
-- 预期结果：
-- 0xE3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855
