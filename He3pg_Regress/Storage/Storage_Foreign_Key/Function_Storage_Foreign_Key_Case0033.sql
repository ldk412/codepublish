-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 从主表删除数据并检查外键表，预期失败
-- 预期失败：删除被外键引用的行
DELETE FROM PKTABLE WHERE ptest1=1;