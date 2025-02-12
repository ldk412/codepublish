-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例66: 测试视图的权限管理。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 创建视图
CREATE VIEW atacc1_view AS SELECT * FROM atacc1;

--Step3: 授予权限
GRANT SELECT ON atacc1_view TO regress_alter_table_user1;

--Step4: 验证权限
SELECT has_table_privilege('regress_alter_table_user1', 'atacc1_view', 'SELECT'); -- 应返回 true



