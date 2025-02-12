-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色BYPASSRLS属性修改，修改角色为NOBYPASSRLS
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_bypassrls;
--step2：修改角色为NOBYPASSRLS；expect：成功
ALTER ROLE regress_test_bypassrls WITH NOBYPASSRLS;

--step3：清理环境；expect：成功
DROP ROLE regress_test_bypassrls;