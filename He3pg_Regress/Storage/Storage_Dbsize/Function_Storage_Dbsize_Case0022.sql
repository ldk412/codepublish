-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 无效输入 - 无效格式（带多个加号和单位），预期失败
SELECT pg_size_bytes('++123 kB');