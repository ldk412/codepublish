-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例38: 测试CHECK约束（列不存在）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 尝试添加CHECK约束（列不存在，应失败）
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 CHECK (test1 > 3);



