-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 超出数值范围（非常大的数），预期失败
SELECT pg_size_bytes('1e1000000000000000000');