-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例91: 测试ALTER TABLE重命名列（失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 尝试重命名不存在的列（应失败）
ALTER TABLE atacc1 RENAME COLUMN nonexistent TO new_test; -- 应失败



