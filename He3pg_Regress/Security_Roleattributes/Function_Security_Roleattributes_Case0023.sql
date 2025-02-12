-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色BYPASSRLS属性设置
-- @owner: sunhuiying 
--step1：创建角色并设置BYPASSRLS；expect：成功
CREATE ROLE regress_test_bypassrls WITH BYPASSRLS;
--step2：查询角色属性；expect：rolbypassrls为true
SELECT rolname, rolbypassrls FROM pg_authid WHERE rolname = 'regress_test_bypassrls';
--step3：清理环境；expect：成功
DROP ROLE regress_test_bypassrls;