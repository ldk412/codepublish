-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例62: 测试视图的约束。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 创建视图
CREATE VIEW atacc1_view AS SELECT test FROM atacc1;

--Step3: 尝试添加约束到视图（应失败）
ALTER TABLE atacc1_view ADD CONSTRAINT check_test CHECK (test > 0); -- 应失败



