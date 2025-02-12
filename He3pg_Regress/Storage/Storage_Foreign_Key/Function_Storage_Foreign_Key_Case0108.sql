-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 测试继承表的外键约束，预期成功
CREATE TABLE pktable_base (base1 int not null);
CREATE TABLE pktable (ptest1 int, primary key(base1), unique(base1, ptest1)) inherits (pktable_base);
CREATE TABLE fktable (ftest1 int REFERENCES pktable(base1));