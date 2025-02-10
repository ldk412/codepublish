-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 删除主表另一行数据并检查外键表（级联），预期成功
DELETE FROM PKTABLE WHERE ptest1=2;
SELECT * FROM PKTABLE;
SELECT * FROM FKTABLE;