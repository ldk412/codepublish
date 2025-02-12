-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色默认CREATEROLE属性
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_def_createrole;
--step2：查询角色属性；expect：rolcreaterole为false
SELECT rolname, rolcreaterole FROM pg_authid WHERE rolname = 'regress_test_def_createrole';
--step3：清理环境；expect：成功
DROP ROLE regress_test_def_createrole;