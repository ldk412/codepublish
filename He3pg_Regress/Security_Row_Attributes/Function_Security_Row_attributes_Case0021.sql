-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 19：验证修改角色登录属性
-- 预期结果：成功
ALTER ROLE regress_test_role_canlogin WITH NOLOGIN;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_role_canlogin';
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