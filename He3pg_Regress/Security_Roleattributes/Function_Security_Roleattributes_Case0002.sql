-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色SUPERUSER属性设置
-- @owner: sunhuiying 
--step1：创建角色并设置SUPERUSER；expect：成功
CREATE ROLE regress_test_superuser WITH SUPERUSER;
--step2：查询角色属性；expect：rolsuper为true
SELECT rolname, rolsuper FROM pg_authid WHERE rolname = 'regress_test_superuser';
--step3：清理环境；expect：成功
DROP ROLE regress_test_superuser;