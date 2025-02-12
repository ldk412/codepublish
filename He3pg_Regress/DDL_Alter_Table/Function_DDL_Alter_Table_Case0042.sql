-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例42: 测试继承表的CHECK约束（INHERIT）。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
DROP TABLE IF EXISTS  atacc2 CASCADE;
DROP TABLE IF EXISTS  atacc3 CASCADE;
CREATE TABLE atacc1 (test int);
CREATE TABLE atacc2 (test2 int);
CREATE TABLE atacc3 (test3 int) INHERITS (atacc1, atacc2);

--Step2: 移除继承关系
ALTER TABLE atacc3 NO INHERIT atacc2;

--Step3: 添加CHECK约束
ALTER TABLE atacc2 ADD CONSTRAINT foo CHECK (test2 > 0);

--Step4: 测试约束（部分应失败）
INSERT INTO atacc2 (test2) VALUES (-3); -- 失败
INSERT INTO atacc2 (test2) VALUES (3); -- 成功

--Step5: 恢复继承关系
ALTER TABLE atacc3 INHERIT atacc2; --失败

--Step6: 测试约束（部分应失败）
INSERT INTO atacc3 (test2) VALUES (-3); -- 成功
INSERT INTO atacc3 (test2) VALUES (3); -- 成功



