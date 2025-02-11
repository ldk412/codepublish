-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 
-- 查询默认的副本身份，成功
SELECT relreplident FROM pg_class WHERE oid = 'test_replica_identity'::regclass;