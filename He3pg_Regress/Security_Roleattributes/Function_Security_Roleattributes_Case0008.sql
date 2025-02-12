-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色CREATEROLE属性设置
-- @owner: sunhuiying 
--step1：创建角色并设置CREATEROLE；expect：成功
CREATE ROLE regress_test_createrole WITH CREATEROLE;
--step2：查询角色属性；expect：rolcreaterole为true
SELECT rolname, rolcreaterole FROM pg_authid WHERE rolname = 'regress_test_createrole';
--step3：清理环境；expect：成功
DROP ROLE regress_test_createrole;