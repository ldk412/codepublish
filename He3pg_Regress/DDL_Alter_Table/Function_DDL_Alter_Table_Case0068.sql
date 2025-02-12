-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例68: 测试视图的依赖关系。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 创建视图
CREATE VIEW atacc1_view AS SELECT * FROM atacc1;

--Step3: 删除基础表（应失败）
DROP TABLE atacc1; -- 应失败，因为视图依赖于表



