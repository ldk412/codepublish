-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 检查主表和外键表数据，预期成功
SELECT * FROM PKTABLE;
SELECT * FROM FKTABLE;