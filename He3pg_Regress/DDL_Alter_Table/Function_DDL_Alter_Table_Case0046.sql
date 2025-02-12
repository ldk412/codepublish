-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例46: 测试PRIMARY KEY约束添加。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 添加PRIMARY KEY约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 PRIMARY KEY (test);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test) VALUES (2); -- 成功
INSERT INTO atacc1 (test) VALUES (2); -- 失败



