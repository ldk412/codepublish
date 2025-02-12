-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色SUPERUSER属性修改
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_superuser;
--step2：修改角色为SUPERUSER；expect：成功
ALTER ROLE regress_test_superuser WITH SUPERUSER;
--step3：查询角色属性；expect：rolsuper为true
SELECT rolname, rolsuper FROM pg_authid WHERE rolname = 'regress_test_superuser';
--step4：修改角色为NOSUPERUSER；expect：成功
ALTER ROLE regress_test_superuser WITH NOSUPERUSER;
--step5：查询角色属性；expect：rolsuper为false
SELECT rolname, rolsuper FROM pg_authid WHERE rolname = 'regress_test_superuser';
--step6：清理环境；expect：成功
DROP ROLE regress_test_superuser;