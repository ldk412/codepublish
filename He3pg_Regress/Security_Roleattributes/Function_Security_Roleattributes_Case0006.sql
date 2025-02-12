-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色INHERIT属性修改
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_inherit;
--step2：修改角色为NOINHERIT；expect：成功
ALTER ROLE regress_test_inherit WITH NOINHERIT;
--step3：查询角色属性；expect：rolinherit为false
SELECT rolname, rolinherit FROM pg_authid WHERE rolname = 'regress_test_inherit';
--step4：修改角色为INHERIT；expect：成功
ALTER ROLE regress_test_inherit WITH INHERIT;
--step5：查询角色属性；expect：rolinherit为true
SELECT rolname, rolinherit FROM pg_authid WHERE rolname = 'regress_test_inherit';
--step6：清理环境；expect：成功
DROP ROLE regress_test_inherit;