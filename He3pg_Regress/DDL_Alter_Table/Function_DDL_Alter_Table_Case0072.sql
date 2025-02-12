-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例72: 测试ALTER TABLE添加列（带有默认值）。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 添加带有默认值的列
ALTER TABLE atacc1 ADD COLUMN test2 int DEFAULT 10;

--Step3: 插入数据
INSERT INTO atacc1 (test) VALUES (1);

--Step4: 查询数据
SELECT * FROM atacc1; -- 应返回 test = 1, test2 = 10



