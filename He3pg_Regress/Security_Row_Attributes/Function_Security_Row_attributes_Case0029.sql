-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 27：验证修改复制属性
-- 预期结果：成功
ALTER ROLE regress_test_replication WITH NOREPLICATION;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_replication';
-- 预期结果：
-- rolsuper: f
-- rolinherit: t
-- rolcreaterole: f
-- rolcreatedb: f
-- rolcanlogin: f
-- rolreplication: f
-- rolbypassrls: f
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL