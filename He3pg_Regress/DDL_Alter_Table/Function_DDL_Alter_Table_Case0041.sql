-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例41: 测试继承表的CHECK约束。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);
CREATE TABLE atacc2 (test2 int);
CREATE TABLE atacc3 (test3 int) INHERITS (atacc1, atacc2);

--Step2: 添加CHECK约束
ALTER TABLE atacc2 ADD CONSTRAINT foo CHECK (test2 > 0);

--Step3: 测试约束（部分应失败）
INSERT INTO atacc2 (test2) VALUES (-3); -- 失败
INSERT INTO atacc2 (test2) VALUES (3); -- 成功



