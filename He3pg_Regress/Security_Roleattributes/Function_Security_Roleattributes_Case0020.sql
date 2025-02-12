-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色REPLICATION属性设置
-- @owner: sunhuiying 
--step1：创建角色并设置REPLICATION；expect：成功
CREATE ROLE regress_test_replication WITH REPLICATION;
--step2：查询角色属性；expect：rolreplication为true
SELECT rolname, rolreplication FROM pg_authid WHERE rolname = 'regress_test_replication';
--step3：清理环境；expect：成功
DROP ROLE regress_test_replication;