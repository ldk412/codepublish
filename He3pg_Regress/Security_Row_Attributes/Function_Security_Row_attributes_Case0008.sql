-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 6：验证非继承属性
-- 预期结果：成功
CREATE ROLE regress_test_inherit WITH NOINHERIT;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_inherit';
-- 预期结果：
-- rolsuper: f
-- rolinherit: f
-- rolcreaterole: f
-- rolcreatedb: f
-- rolcanlogin: f
-- rolreplication: f
-- rolbypassrls: f
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL