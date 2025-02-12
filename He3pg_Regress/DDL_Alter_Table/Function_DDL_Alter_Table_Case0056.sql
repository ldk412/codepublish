-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例56: 测试PRIMARY KEY约束添加（多列，部分成功）。预期结果：部分成功，部分失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int);

--Step2: 添加PRIMARY KEY约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 PRIMARY KEY (test, test2);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test, test2) VALUES (4, 4); -- 成功
INSERT INTO atacc1 (test, test2) VALUES (4, 5); -- 成功
INSERT INTO atacc1 (test, test2) VALUES (5, 4); -- 成功
INSERT INTO atacc1 (test, test2) VALUES (5, 5); -- 成功
INSERT INTO atacc1 (test, test2) VALUES (4, 4); -- 失败



