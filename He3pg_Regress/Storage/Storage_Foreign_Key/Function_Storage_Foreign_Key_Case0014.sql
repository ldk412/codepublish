-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入失败数据到多列外键表，预期失败
-- 预期失败：插入不存在的外键值
INSERT INTO FKTABLE VALUES (100, 2, 4);
-- 预期失败：插入不匹配的外键值
INSERT INTO FKTABLE VALUES (2, 2, 4);
-- 预期失败：插入混合 NULL 和非 NULL 的外键值
INSERT INTO FKTABLE VALUES (NULL, 2, 4);
INSERT INTO FKTABLE VALUES (1, NULL, 4);