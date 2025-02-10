-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入成功数据到外键表，预期成功
INSERT INTO pktable(base1,ptest1) VALUES (3, 1);
INSERT INTO fktable(ftest1, ftest2) VALUES (3, 1);