-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 32：验证重新设置绕过行级安全属性
-- 预期结果：成功
ALTER ROLE regress_test_bypassrls WITH BYPASSRLS;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_bypassrls';
-- 预期结果：
-- rolsuper: f
-- rolinherit: t
-- rolcreaterole: f
-- rolcreatedb: f
-- rolcanlogin: f
-- rolreplication: f
-- rolbypassrls: t
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL