-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 单独的单位，预期失败
SELECT pg_size_bytes('kb');