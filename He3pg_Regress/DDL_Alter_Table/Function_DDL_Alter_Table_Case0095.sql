-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例95: 测试ALTER TABLE添加CHECK约束（失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 尝试添加CHECK约束（应失败）
ALTER TABLE atacc1 ADD CONSTRAINT check_test CHECK (nonexistent_column > 0); -- 应失败



