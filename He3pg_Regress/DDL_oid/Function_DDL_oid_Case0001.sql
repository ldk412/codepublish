-- @testpoint: Regress, Function, DDL_oid
-- @owner:jiamin

--检查表是否存在，如果存在先删除表，预期成功
drop table if exists OID_TBL;
-- 测试用例：创建表，成功
CREATE TABLE OID_TBL(f1 oid);
-- 删除表，成功
DROP TABLE OID_TBL;