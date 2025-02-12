-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 测试多列外键约束的继承表（类型不匹配），预期失败
-- 类型不匹配
CREATE TABLE pktable_base(base1 int not null, base2 int);
CREATE TABLE pktable(ptest1 inet, ptest2 inet[], primary key(base1, ptest1), foreign key(base2, ptest2) references
                                             pktable(base1, ptest1)) inherits (pktable_base);