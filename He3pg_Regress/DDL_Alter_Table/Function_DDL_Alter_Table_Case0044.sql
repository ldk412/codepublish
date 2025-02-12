-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例44: 测试UNIQUE约束添加（失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 插入重复数据
INSERT INTO atacc1 (test) VALUES (2);
INSERT INTO atacc1 (test) VALUES (2);

--Step3: 尝试添加UNIQUE约束（应失败）
ALTER TABLE atacc1 ADD CONSTRAINT atacc_test1 UNIQUE (test);



