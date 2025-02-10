-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 删除主表数据并检查外键表（级联），预期成功
DELETE FROM PKTABLE WHERE ptest1=1 AND ptest2=5 AND ptest3=3;
SELECT * FROM PKTABLE;
SELECT * FROM FKTABLE;