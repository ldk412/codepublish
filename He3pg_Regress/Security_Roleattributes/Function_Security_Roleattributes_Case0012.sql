-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色CREATEDB属性修改
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_createdb;
--step2：修改角色为CREATEDB；expect：成功
ALTER ROLE regress_test_createdb WITH CREATEDB;
--step3：查询角色属性；expect：rolcreatedb为true
SELECT rolname, rolcreatedb FROM pg_authid WHERE rolname = 'regress_test_createdb';
--step4：修改角色为NOCREATEDB；expect：成功
ALTER ROLE regress_test_createdb WITH NOCREATEDB;
--step5：查询角色属性；expect：rolcreatedb为false
SELECT rolname, rolcreatedb FROM pg_authid WHERE rolname = 'regress_test_createdb';
--step6：清理环境；expect：成功
DROP ROLE regress_test_createdb;