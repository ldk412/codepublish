-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色默认CREATEDB属性
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_def_createdb;
--step2：查询角色属性；expect：rolcreatedb为false
SELECT rolname, rolcreatedb FROM pg_authid WHERE rolname = 'regress_test_def_createdb';
--step3：清理环境；expect：成功
DROP ROLE regress_test_def_createdb;