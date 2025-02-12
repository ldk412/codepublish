-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色CANLOGIN属性设置
-- @owner: sunhuiying 
--step1：创建角色并设置LOGIN；expect：成功
CREATE ROLE regress_test_role_canlogin WITH LOGIN;
--step2：查询角色属性；expect：rolcanlogin为true
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_role_canlogin';
--step3：清理环境；expect：成功
DROP ROLE regress_test_role_canlogin;