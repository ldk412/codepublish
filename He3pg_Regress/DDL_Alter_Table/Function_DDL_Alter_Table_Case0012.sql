-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例12: 测试外键约束添加（NOT VALID）。预期结果：成功
--Step1: 创建表
CREATE TABLE attmp2 (a int primary key);
CREATE TABLE attmp3 (a int);

--Step2: 插入数据
INSERT INTO attmp2 VALUES (1);
INSERT INTO attmp3 VALUES (1);
INSERT INTO attmp3 VALUES (2); -- 违反外键约束

--Step3: 添加外键约束（NOT VALID）
ALTER TABLE attmp3 ADD CONSTRAINT attmpconstr FOREIGN KEY (a) REFERENCES attmp2 MATCH FULL NOT VALID;

--Step4: 验证外键约束
ALTER TABLE attmp3 VALIDATE CONSTRAINT attmpconstr; -- 失败

--Step5: 删除违反约束的数据
DELETE FROM attmp3 WHERE a = 2;

--Step6: 验证外键约束
ALTER TABLE attmp3 VALIDATE CONSTRAINT attmpconstr; -- 成功

--Step7: 删除表
DROP TABLE attmp3;
DROP TABLE attmp2;


