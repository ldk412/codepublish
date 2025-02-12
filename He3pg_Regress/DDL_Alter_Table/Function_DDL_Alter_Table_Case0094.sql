-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例94: 测试ALTER TABLE添加CHECK约束。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 添加CHECK约束
ALTER TABLE atacc1 ADD CONSTRAINT check_test CHECK (test > 0);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test) VALUES (-1); -- 失败
INSERT INTO atacc1 (test) VALUES (1); -- 成功



