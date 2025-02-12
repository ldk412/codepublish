-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例57: 测试PRIMARY KEY约束添加（多列，命名测试）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int, PRIMARY KEY (test));

--Step2: 添加PRIMARY KEY约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test2 PRIMARY KEY (test2);--失败

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test2, test) VALUES (3, 3); -- 成功
INSERT INTO atacc1 (test2, test) VALUES (2, 3); -- 失败
INSERT INTO atacc1 (test2, test) VALUES (1, NULL); -- 失败



