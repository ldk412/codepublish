-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入数据到主表和外键表，预期成功
INSERT INTO pktable(base1, ptest1) VALUES (1, 1);
INSERT INTO pktable(base1, ptest1) VALUES (2, 2);