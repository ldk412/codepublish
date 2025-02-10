-- @testpoint: Regress, Function, DDL_oid
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists OID_TBL;
-- 创建表，成功
CREATE TABLE OID_TBL(f1 oid);

-- 插入无效 OID 值 - 超出范围的正数，失败
INSERT INTO OID_TBL(f1) VALUES ('32958209582039852935');
-- 预期结果：失败
-- ERROR:  value "32958209582039852935" is out of range for type oid

-- 删除表，成功
DROP TABLE OID_TBL;