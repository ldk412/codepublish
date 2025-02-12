-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 


-- 设置非可推迟的唯一约束作为副本身份，成功
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_unique_nondefer;

-- 设置唯一索引作为副本身份，成功
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_keyab_key;