-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 插入默认值到主表，预期成功
INSERT INTO PKTABLE VALUES (-1, -2, 'The Default!');