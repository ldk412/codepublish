-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 测试外键约束的类型不匹配（显式指定），预期失败
-- 类型不匹配
CREATE TABLE FKTABLE (ftest1 inet REFERENCES pktable(ptest1));