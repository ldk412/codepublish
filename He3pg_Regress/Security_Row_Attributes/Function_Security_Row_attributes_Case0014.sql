-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 12：验证重新设置创建角色属性
-- 预期结果：成功
ALTER ROLE regress_test_createrole WITH CREATEROLE;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_createrole';
-- 预期结果：
-- rolsuper: f
-- rolinherit: t
-- rolcreaterole: t
-- rolcreatedb: f
-- rolcanlogin: f
-- rolreplication: f
-- rolbypassrls: f
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL