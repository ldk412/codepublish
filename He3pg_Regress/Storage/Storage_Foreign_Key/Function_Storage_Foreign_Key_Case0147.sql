-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 测试可延迟的外键约束（初始延迟），预期成功
DROP TABLE fktable, pktable;
CREATE TABLE pktable (
    id INT4 PRIMARY KEY,
    other INT4
);
CREATE TABLE fktable (
    id INT4 PRIMARY KEY,
    fk INT4 REFERENCES pktable DEFERRABLE INITIALLY DEFERRED
);