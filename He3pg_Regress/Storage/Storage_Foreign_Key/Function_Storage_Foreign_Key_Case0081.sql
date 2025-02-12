-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 测试外键约束的类型兼容（隐式转换），预期成功
CREATE TABLE FKTABLE (ftest1 int8 REFERENCES pktable);