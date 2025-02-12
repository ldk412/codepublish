-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例40: 测试命名约束。预期结果：插入失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int CHECK (test > 3), test2 int);

--Step2: 添加CHECK约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test2 CHECK (test2 > test);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test2, test) VALUES (3, 4); -- 失败



