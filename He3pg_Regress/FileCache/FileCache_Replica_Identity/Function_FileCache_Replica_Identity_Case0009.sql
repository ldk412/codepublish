-- @testpoint: Regress, Function, FileCache_Replica_Identity
-- @owner: zhongshikang 
-- 创建表并设置副本身份，预期成功
CREATE TABLE test_replica_identity2 (id int UNIQUE NOT NULL);
ALTER TABLE test_replica_identity2 REPLICA IDENTITY USING INDEX test_replica_identity2_id_key;
-- 修改表结构，预期成功并保留副本身份
ALTER TABLE test_replica_identity2 ALTER COLUMN id TYPE bigint;
-- 创建表并设置副本身份，预期成功
CREATE TABLE test_replica_identity3 (id int NOT NULL);
CREATE UNIQUE INDEX test_replica_identity3_id_key ON test_replica_identity3 (id);
ALTER TABLE test_replica_identity3 REPLICA IDENTITY USING INDEX test_replica_identity3_id_key;
-- 修改表结构，预期成功并保留副本身份
ALTER TABLE test_replica_identity3 ALTER COLUMN id TYPE bigint;