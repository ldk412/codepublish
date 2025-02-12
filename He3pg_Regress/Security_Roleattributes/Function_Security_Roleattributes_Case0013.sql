-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色默认CANLOGIN属性
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_def_role_canlogin;
--step2：查询角色属性；expect：rolcanlogin为false
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_def_role_canlogin';
--step3：清理环境；expect：成功
DROP ROLE regress_test_def_role_canlogin;