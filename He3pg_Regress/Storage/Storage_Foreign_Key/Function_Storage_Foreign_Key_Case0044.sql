-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 尝试删除主表数据（应失败），预期失败
-- 删除被外键引用的行
DELETE FROM PKTABLE WHERE ptest1=1 AND ptest2=2 AND ptest3=3;