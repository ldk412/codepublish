-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 尝试更新主表另一行数据（应成功），预期成功
UPDATE PKTABLE SET ptest1=1 WHERE ptest2=3;