-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例14: 测试外键约束添加（混合类型，显式列名）。预期结果：成功
--Step1: 创建表
CREATE TABLE pktable (ptest1 int PRIMARY KEY);
CREATE TABLE fktable (ftest1 int8);

--Step2: 添加外键约束（显式列名）
ALTER TABLE fktable ADD FOREIGN KEY (ftest1) REFERENCES pktable(ptest1);

--Step3: 验证外键约束
INSERT INTO pktable VALUES (42);
INSERT INTO fktable VALUES (42); -- 成功


--Step4: 删除表
DROP TABLE fktable;
DROP TABLE pktable;


