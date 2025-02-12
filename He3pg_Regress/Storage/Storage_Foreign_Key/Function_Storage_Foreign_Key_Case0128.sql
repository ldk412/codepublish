-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入失败数据到主表，预期失败
-- 插入不存在的外键值
INSERT INTO pktable (base1, ptest1, base2, ptest2) VALUES (2, 3, 3, 2);