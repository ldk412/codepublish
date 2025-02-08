-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 4：验证重新设置超级用户属性
-- 预期结果：成功
ALTER ROLE regress_test_superuser WITH SUPERUSER;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_superuser';
-- 预期结果：
-- rolsuper: t
-- rolinherit: t
-- rolcreaterole: f
-- rolcreatedb: f
-- rolcanlogin: f
-- rolreplication: f
-- rolbypassrls: f
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL