-- @testpoint: Regress, Function, Security_Roleattributes, 验证用户CANLOGIN属性修改
-- @owner: sunhuiying 
--step1：创建用户；expect：成功
CREATE USER regress_test_user_canlogin;
--step2：修改用户为NOLOGIN；expect：成功
ALTER USER regress_test_user_canlogin WITH NOLOGIN;
--step3：查询用户属性；expect：rolcanlogin为false
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_user_canlogin';
--step4：修改用户为LOGIN；expect：成功
ALTER USER regress_test_user_canlogin WITH LOGIN;
--step5：查询用户属性；expect：rolcanlogin为true
SELECT rolname, rolcanlogin FROM pg_authid WHERE rolname = 'regress_test_user_canlogin';
--step6：清理环境；expect：成功
DROP USER regress_test_user_canlogin;