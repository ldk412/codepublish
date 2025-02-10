-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 尝试删除主表另一行数据（应成功），预期成功
DELETE FROM PKTABLE WHERE ptest1=2;