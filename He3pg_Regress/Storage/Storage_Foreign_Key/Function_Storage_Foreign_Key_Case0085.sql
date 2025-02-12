-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 更新外键表数据（失败），预期失败
-- 更新为不存在的外键值
UPDATE FKTABLE SET ftest1 = ftest1 + 1;