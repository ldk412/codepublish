-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例36: 测试CHECK约束的添加。预期结果：成功
--Step1: 创建表
CREATE TABLE atacc1 (test int);

--Step2: 添加CHECK约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 CHECK (test > 3);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test) VALUES (2); -- 失败
INSERT INTO atacc1 (test) VALUES (4); -- 成功



