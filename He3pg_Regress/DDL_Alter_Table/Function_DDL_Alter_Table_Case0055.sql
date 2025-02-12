-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例55: 测试PRIMARY KEY约束添加（多列，列不存在）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 尝试添加PRIMARY KEY约束（列不存在，应失败）
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 PRIMARY KEY (test1, test2);



