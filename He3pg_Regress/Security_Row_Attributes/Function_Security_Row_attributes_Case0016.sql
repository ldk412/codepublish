-- @testpoint: Regress, Function, Security_Row_attributes
-- @owner: wuxiaofeng 
-- 用例描述 14：验证创建数据库属性
-- 预期结果：成功
CREATE ROLE regress_test_createdb WITH CREATEDB;
SELECT * FROM pg_authid WHERE rolname = 'regress_test_createdb';
-- 预期结果：
-- rolsuper: f
-- rolinherit: t
-- rolcreaterole: f
-- rolcreatedb: t
-- rolcanlogin: f
-- rolreplication: f
-- rolbypassrls: f
-- rolconnlimit: -1
-- rolpassword: NULL
-- rolvaliduntil: NULL