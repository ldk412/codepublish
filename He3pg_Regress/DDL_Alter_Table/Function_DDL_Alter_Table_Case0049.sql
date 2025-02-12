-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例49: 测试PRIMARY KEY约束添加（非空默认值）。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 插入数据
INSERT INTO atacc1 (test) VALUES (0);

--Step3: 添加PRIMARY KEY约束
ALTER TABLE atacc1 ADD COLUMN test2 int DEFAULT 0 PRIMARY KEY;



