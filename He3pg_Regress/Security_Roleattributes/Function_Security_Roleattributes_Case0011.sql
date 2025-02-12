-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色CREATEDB属性设置
-- @owner: sunhuiying 
--step1：创建角色并设置CREATEDB；expect：成功
CREATE ROLE regress_test_createdb WITH CREATEDB;
--step2：查询角色属性；expect：rolcreatedb为true
SELECT rolname, rolcreatedb FROM pg_authid WHERE rolname = 'regress_test_createdb';
--step3：清理环境；expect：成功
DROP ROLE regress_test_createdb;