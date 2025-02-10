-- @testpoint: Regress, Function, FileCache_Replica_Identity
-- @owner: zhongshikang 
-- 查询系统表的副本身份，预期成功
SELECT relreplident FROM pg_class WHERE oid = 'pg_class'::regclass;
-- 预期结果：
--  relreplident
--  -------------
--  n
SELECT relreplident FROM pg_class WHERE oid = 'pg_constraint'::regclass;
-- 预期结果：
--  relreplident
--  -------------
--  n