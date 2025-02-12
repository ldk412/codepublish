-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例39: 测试复杂CHECK约束。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int, test3 int);

--Step2: 添加CHECK约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 CHECK (test + test2 < test3 * 4);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc1 (test, test2, test3) VALUES (4, 4, 2); -- 失败
INSERT INTO atacc1 (test, test2, test3) VALUES (4, 4, 5); -- 成功



