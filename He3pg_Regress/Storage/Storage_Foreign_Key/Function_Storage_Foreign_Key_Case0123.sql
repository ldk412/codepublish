-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 更新主表中的数据（成功），预期成功
UPDATE pktable SET base1=base1*4 WHERE base1<3;