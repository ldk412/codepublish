-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 负数点和空格单位，预期失败
SELECT pg_size_bytes('-. kb');