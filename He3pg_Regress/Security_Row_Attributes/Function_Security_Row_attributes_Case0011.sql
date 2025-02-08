-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 9：验证默认创建角色属性
-- 预期结果：成功
CREATE ROLE regress_test_def_createrole;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_def_createrole';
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