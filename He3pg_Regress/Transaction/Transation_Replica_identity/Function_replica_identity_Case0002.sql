-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 


-- 清理环境
DROP INDEX IF EXISTS test_replica_identity_keyab;
DROP INDEX IF EXISTS test_replica_identity_oid_idx;
DROP INDEX IF EXISTS test_replica_identity_keyab_key;
DROP INDEX IF EXISTS test_replica_identity_nonkey;
DROP INDEX IF EXISTS test_replica_identity_hash;
DROP INDEX IF EXISTS test_replica_identity_expr;
DROP INDEX IF EXISTS test_replica_identity_partial;

-- 创建普通索引，成功
CREATE INDEX test_replica_identity_keyab ON test_replica_identity (keya, keyb);
-- 创建唯一索引，成功
CREATE UNIQUE INDEX test_replica_identity_oid_idx ON test_replica_identity (oid);
-- 创建唯一索引，成功
CREATE UNIQUE INDEX test_replica_identity_keyab_key ON test_replica_identity (keya, keyb);
-- 创建唯一索引，成功
CREATE UNIQUE INDEX test_replica_identity_nonkey ON test_replica_identity (keya, nonkey);
-- 创建哈希索引，成功
CREATE INDEX test_replica_identity_hash ON test_replica_identity USING hash (nonkey);
-- 创建表达式索引，成功
CREATE UNIQUE INDEX test_replica_identity_expr ON test_replica_identity (keya, keyb, (3));
-- 创建部分索引，成功
CREATE UNIQUE INDEX test_replica_identity_partial ON test_replica_identity (keya, keyb) WHERE keyb != '3';