-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 更新主表数据并检查外键表，预期失败
-- 更新被外键引用的行
UPDATE PKTABLE SET ptest1=0 WHERE ptest1=2;