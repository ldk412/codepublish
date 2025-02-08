-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 空字符串，预期失败
SELECT pg_size_bytes('');