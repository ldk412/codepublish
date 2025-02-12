-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 删除主表另一行数据并检查外键表（应无变化），预期成功
DELETE FROM PKTABLE WHERE ptest2=-1 AND ptest3=5;
SELECT * FROM PKTABLE;
SELECT * FROM FKTABLE;