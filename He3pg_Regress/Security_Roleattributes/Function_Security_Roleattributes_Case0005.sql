-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色INHERIT属性设置
-- @owner: sunhuiying 
--step1：创建角色并设置NOINHERIT；expect：成功
CREATE ROLE regress_test_inherit WITH NOINHERIT;
--step2：查询角色属性；expect：rolinherit为false
SELECT rolname, rolinherit FROM pg_authid WHERE rolname = 'regress_test_inherit';
--step3：清理环境；expect：成功
DROP ROLE regress_test_inherit;