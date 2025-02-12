-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例101: 清理测试环境。预期结果：成功
--Step1: 删除表
DROP TABLE IF EXISTS atacc1 CASCADE;
DROP TABLE IF EXISTS parent_table CASCADE;
DROP TABLE IF EXISTS child_table CASCADE;
DROP TABLE IF EXISTS fktable CASCADE;

--Step2: 删除临时表
DROP TABLE IF EXISTS PKTABLE CASCADE;
DROP TABLE IF EXISTS FKTABLE CASCADE;

--Step3: 删除角色
DROP ROLE IF EXISTS regress_alter_table_user1;


