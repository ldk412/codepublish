-- @testpoint: Regress, Function, FileCache_Replica_Identity
-- @owner: zhongshikang 
-- 设置副本身份为默认值，预期成功
ALTER TABLE test_replica_identity REPLICA IDENTITY DEFAULT;
SELECT relreplident FROM pg_class WHERE oid = 'test_replica_identity'::regclass;
-- 预期结果：
--  relreplident
--  -------------
--  d
-- 设置副本身份为完整，预期成功
ALTER TABLE test_replica_identity REPLICA IDENTITY FULL;
SELECT relreplident FROM pg_class WHERE oid = 'test_replica_identity'::regclass;
-- 预期结果：
--  relreplident
--  -------------
--  f