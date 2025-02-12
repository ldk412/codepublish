-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色CREATEROLE属性修改
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_createrole;
--step2：修改角色为CREATEROLE；expect：成功
ALTER ROLE regress_test_createrole WITH CREATEROLE;
--step3：查询角色属性；expect：rolcreaterole为true
SELECT rolname, rolcreaterole FROM pg_authid WHERE rolname = 'regress_test_createrole';
--step4：修改角色为NOCREATEROLE；expect：成功
ALTER ROLE regress_test_createrole WITH NOCREATEROLE;
--step5：查询角色属性；expect：rolcreaterole为false
SELECT rolname, rolcreaterole FROM pg_authid WHERE rolname = 'regress_test_createrole';
--step6：清理环境；expect：成功
DROP ROLE regress_test_createrole;