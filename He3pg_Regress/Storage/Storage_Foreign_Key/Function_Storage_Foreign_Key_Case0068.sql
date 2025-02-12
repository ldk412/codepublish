-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 更新主表数据并检查外键表（设置默认值），预期成功
UPDATE PKTABLE SET ptest1=0, ptest2=-1, ptest3=-2 WHERE ptest2=2;
SELECT * FROM PKTABLE;
SELECT * FROM FKTABLE;