-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入数据到主表，预期成功
INSERT INTO pktable (base1, ptest1, base2, ptest2) VALUES (1, 1, 1, 1);
INSERT INTO pktable (base1, ptest1, base2, ptest2) VALUES (2, 1, 1, 1);
INSERT INTO pktable (base1, ptest1, base2, ptest2) VALUES (2, 2, 2, 1);
INSERT INTO pktable (base1, ptest1, base2, ptest2) VALUES (1, 3, 2, 2);