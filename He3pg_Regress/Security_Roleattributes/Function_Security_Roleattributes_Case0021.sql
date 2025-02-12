-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色REPLICATION属性修改
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_replication;
--step2：修改角色为REPLICATION；expect：成功
ALTER ROLE regress_test_replication WITH REPLICATION;
--step3：查询角色属性；expect：rolreplication为true
SELECT rolname, rolreplication FROM pg_authid WHERE rolname = 'regress_test_replication';
--step4：修改角色为NOREPLICATION；expect：成功
ALTER ROLE regress_test_replication WITH NOREPLICATION;
--step5：查询角色属性；expect：rolreplication为false
SELECT rolname, rolreplication FROM pg_authid WHERE rolname = 'regress_test_replication';
--step6：清理环境；expect：成功
DROP ROLE regress_test_replication;