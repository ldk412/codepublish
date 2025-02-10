-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 删除失败的外键表，预期失败
-- 表不存在
DROP TABLE FKTABLE_FAIL1;
DROP TABLE FKTABLE_FAIL2;