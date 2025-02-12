-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例43: 测试UNIQUE约束添加。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 添加UNIQUE约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 UNIQUE (test);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test) VALUES (2); -- 成功
INSERT INTO atacc1 (test) VALUES (2); -- 失败



