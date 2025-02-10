-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 尝试更新主表数据（应失败），预期失败
-- 更新被外键引用的行
UPDATE PKTABLE SET ptest2=5 WHERE ptest2=2;