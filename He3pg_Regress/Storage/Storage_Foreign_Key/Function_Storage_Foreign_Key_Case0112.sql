-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 尝试删除主表中的数据（失败），预期失败
-- 删除被外键引用的行
DELETE FROM pktable WHERE base1>2;