-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 尝试更新主表中的数据（失败），预期失败
-- 更新被外键引用的行
UPDATE pktable SET base1=3 WHERE base1=1;