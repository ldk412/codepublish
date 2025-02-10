-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 更新主表数据并检查外键表（设置 NULL），预期成功
UPDATE PKTABLE SET ptest2=5 WHERE ptest2=2;
SELECT * FROM PKTABLE;
SELECT * FROM FKTABLE;