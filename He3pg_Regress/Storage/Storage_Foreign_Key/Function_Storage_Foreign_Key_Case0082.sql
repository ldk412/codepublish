-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入数据到主表和外键表，预期成功
INSERT INTO PKTABLE VALUES(42);
INSERT INTO FKTABLE VALUES(42);