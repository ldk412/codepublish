-- @testpoint: Regress, Function, Security_Roleattributes, 验证用户默认CANLOGIN属性
-- @owner: sunhuiying 
--step1：创建用户；expect：成功
CREATE USER regress_test_def_user_canlogin;
--step2：查询用户属性；expect：rolcanlogin为true
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_def_user_canlogin';
--step3：清理环境；expect：成功
DROP USER regress_test_def_user_canlogin;