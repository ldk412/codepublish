-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入失败数据到外键表，预期失败
-- 插入不存在的外键值
INSERT INTO fktable(ftest1, ftest2) VALUES (3, 1);