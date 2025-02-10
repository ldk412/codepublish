-- @testpoint: Regress, Function, FileCache_Replica_Identity
-- @owner: zhongshikang
-- 使用非延迟的唯一约束设置副本身份，预期成功
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_unique_nondefer;
-- 使用非延迟的唯一索引设置副本身份，预期成功
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_keyab_key;
SELECT relreplident FROM pg_class WHERE oid = 'test_replica_identity'::regclass;
-- 预期结果：
--  relreplident
--  -------------
--  i