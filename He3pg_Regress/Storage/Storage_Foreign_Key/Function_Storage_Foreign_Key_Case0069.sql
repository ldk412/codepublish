-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 删除主表数据并检查外键表（设置 NULL），预期成功
DELETE FROM PKTABLE WHERE ptest1=2 AND ptest2=3 AND ptest3=4;
SELECT * FROM PKTABLE;
SELECT * FROM FKTABLE;