-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 
-- 设置主键作为副本身份，成功
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_pkey;

-- 查询副本身份，成功
SELECT relreplident FROM pg_class WHERE oid = 'test_replica_identity'::regclass;