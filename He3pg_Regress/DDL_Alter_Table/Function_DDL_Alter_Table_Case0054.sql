-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例54: 测试PRIMARY KEY约束添加（多列，失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int);

--Step2: 插入重复数据
INSERT INTO atacc1 (test, test2) VALUES (4, 4);
INSERT INTO atacc1 (test, test2) VALUES (4, 4);

--Step3: 尝试添加PRIMARY KEY约束（应失败）
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 PRIMARY KEY (test, test2);



