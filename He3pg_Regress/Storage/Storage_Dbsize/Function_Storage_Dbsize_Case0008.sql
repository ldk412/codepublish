-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 多余的单位，预期失败
SELECT pg_size_bytes('1 AB A');