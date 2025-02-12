-- @testpoint: Regress, Function, Security_Roleattributes, 验证用户CANLOGIN属性设置
-- @owner: sunhuiying 
--step1：创建用户并设置NOLOGIN；expect：成功
CREATE USER regress_test_user_canlogin WITH NOLOGIN;
--step2：查询用户属性；expect：rolcanlogin为false
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_user_canlogin';
--step3：清理环境；expect：成功
DROP USER regress_test_user_canlogin;