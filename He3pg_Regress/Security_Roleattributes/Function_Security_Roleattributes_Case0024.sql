-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色BYPASSRLS属性修改
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_bypassrls;
--step2：修改角色为BYPASSRLS；expect：成功
ALTER ROLE regress_test_bypassrls WITH BYPASSRLS;
--step3：查询角色属性；expect：rolbypassrls为true
SELECT rolname, rolbypassrls FROM pg_authid WHERE rolname = 'regress_test_bypassrls';
--step4：修改角色为NOBYPASSRLS；expect：成功
ALTER ROLE regress_test_bypassrls WITH NOBYPASSRLS;
--step5：查询角色属性；expect：rolbypassrls为false
SELECT rolname, rolbypassrls FROM pg_authid WHERE rolname = 'regress_test_bypassrls';
--step6：清理环境；expect：成功
DROP ROLE regress_test_bypassrls;