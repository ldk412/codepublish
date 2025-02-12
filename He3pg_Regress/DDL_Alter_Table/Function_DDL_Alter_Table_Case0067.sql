-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例67: 测试视图的权限撤销。预期结果：成功
--Step1: 撤销权限
REVOKE SELECT ON atacc1_view FROM regress_alter_table_user1;

--Step2: 验证权限
SELECT has_table_privilege('regress_alter_table_user1', 'atacc1_view', 'SELECT'); -- 应返回 false



