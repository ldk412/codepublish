-- @testpoint: Regress, Function, Security_Roleattributes, 验证角色默认REPLICATION属性
-- @owner: sunhuiying 
--step1：创建角色；expect：成功
CREATE ROLE regress_test_def_replication;
--step2：查询角色属性；expect：rolreplication为false
SELECT rolname, rolreplication FROM pg_authid WHERE rolname = 'regress_test_def_replication';
--step3：清理环境；expect：成功
DROP ROLE regress_test_def_replication;