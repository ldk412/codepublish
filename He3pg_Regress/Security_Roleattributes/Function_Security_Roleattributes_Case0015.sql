-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色CANLOGIN属性修改
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_role_canlogin;
--step2：修改角色为LOGIN；expect：成功
ALTER ROLE regress_test_role_canlogin WITH LOGIN;
--step3：查询角色属性；expect：rolcanlogin为true
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_role_canlogin';
--step4：修改角色为NOLOGIN；expect：成功
ALTER ROLE regress_test_role_canlogin WITH NOLOGIN;
--step5：查询角色属性；expect：rolcanlogin为false
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_role_canlogin';
--step6：清理环境；expect：成功
DROP ROLE regress_test_role_canlogin;