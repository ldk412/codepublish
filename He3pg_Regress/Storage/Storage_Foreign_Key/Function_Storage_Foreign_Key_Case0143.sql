-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 测试可延迟的外键约束，预期成功
CREATE TABLE pktable (
    id INT4 PRIMARY KEY,
    other INT4
);
CREATE TABLE fktable (
    id INT4 PRIMARY KEY,
    fk INT4 REFERENCES pktable DEFERRABLE
);