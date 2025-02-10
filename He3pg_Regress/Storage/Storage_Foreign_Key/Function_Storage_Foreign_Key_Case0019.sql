-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 删除多列主键表和外键表，预期成功
DROP TABLE PKTABLE CASCADE;
DROP TABLE FKTABLE;