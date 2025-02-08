-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 23：验证修改用户登录属性
-- 预期结果：成功
ALTER USER regress_test_user_canlogin WITH LOGIN;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_user_canlogin';
-- 预期结果：
-- rolsuper: f
-- rolinherit: t
-- rolcreaterole: f
-- rolcreatedb: f
-- rolcanlogin: t
-- rolreplication: f
-- rolbypassrls: f
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL