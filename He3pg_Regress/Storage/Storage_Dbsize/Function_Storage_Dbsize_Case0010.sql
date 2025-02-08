-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 超出bigint范围，预期失败
SELECT pg_size_bytes('9223372036854775807.9');