-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色默认INHERIT属性
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_def_inherit;
--step2：查询角色属性；expect：rolinherit为true
SELECT rolname, rolinherit FROM pg_authid WHERE rolname = 'regress_test_def_inherit';
--step3：清理环境；expect：成功
DROP ROLE regress_test_def_inherit;