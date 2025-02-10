-- @testpoint: Regress, Function, FileCache_Replica_Identity
-- @owner: zhongshikang 
-- 查询默认的副本身份，预期成功
SELECT relreplident FROM pg_class WHERE oid = 'test_replica_identity'::regclass;
-- 预期结果：
--  relreplident
--  -------------
--  d