-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 26：验证复制属性
-- 预期结果：成功
CREATE ROLE regress_test_replication WITH REPLICATION;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_replication';
-- 预期结果：
-- rolsuper: f
-- rolinherit: t
-- rolcreaterole: f
-- rolcreatedb: f
-- rolcanlogin: f
-- rolreplication: t
-- rolbypassrls: f
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL