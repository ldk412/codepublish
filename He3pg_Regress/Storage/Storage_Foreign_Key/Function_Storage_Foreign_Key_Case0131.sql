-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 删除主表中的数据（成功），预期成功
DELETE FROM pktable WHERE base2=2;
DELETE FROM pktable WHERE base1=2;