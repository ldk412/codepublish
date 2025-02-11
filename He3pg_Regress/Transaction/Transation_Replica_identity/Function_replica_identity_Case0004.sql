-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 
-- 查询系统表的副本身份，成功
SELECT relreplident FROM pg_class WHERE oid = 'pg_class'::regclass;
SELECT relreplident FROM pg_class WHERE oid = 'pg_constraint'::regclass;