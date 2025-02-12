-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例69: 测试视图的更新限制。预期结果:失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int);

--Step2: 创建视图
CREATE VIEW atacc1_view AS SELECT test FROM atacc1;

--Step3: 尝试更新视图
UPDATE atacc1_view SET test = 5 WHERE test IS NULL; --不会更新数据



