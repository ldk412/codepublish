-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 
-- 创建表并设置唯一约束作为副本身份，成功
CREATE TABLE test_replica_identity2 (id int UNIQUE NOT NULL);
ALTER TABLE test_replica_identity2 REPLICA IDENTITY USING INDEX test_replica_identity2_id_key;

-- 修改列类型，成功
ALTER TABLE test_replica_identity2 ALTER COLUMN id TYPE bigint;

-- 创建表并设置唯一索引作为副本身份，成功
CREATE TABLE test_replica_identity3 (id int NOT NULL);
CREATE UNIQUE INDEX test_replica_identity3_id_key ON test_replica_identity3 (id);
ALTER TABLE test_replica_identity3 REPLICA IDENTITY USING INDEX test_replica_identity3_id_key;

-- 修改列类型，成功
ALTER TABLE test_replica_identity3 ALTER COLUMN id TYPE bigint;