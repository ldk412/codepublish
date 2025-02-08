-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 单数形式的单位，预期失败
SELECT pg_size_bytes('1 byte');