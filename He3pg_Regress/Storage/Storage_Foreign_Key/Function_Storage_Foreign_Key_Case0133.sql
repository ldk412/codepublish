-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 测试多列外键约束的继承表（类型不匹配），预期失败
-- 类型不匹配
CREATE TABLE pktable_base(base1 int not null);
CREATE TABLE pktable(ptest1 inet, primary key(base1, ptest1)) inherits (pktable_base);
CREATE TABLE fktable(ftest1 cidr, ftest2 int[], foreign key (ftest1, ftest2) references pktable);