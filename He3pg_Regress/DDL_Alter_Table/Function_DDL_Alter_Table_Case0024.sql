-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例24: 测试外键约束添加（多列，部分成功）。预期结果：部分成功，部分失败
--Step1: 创建表
CREATE TABLE pktable (ptest1 int, ptest2 text, PRIMARY KEY(ptest1, ptest2));
CREATE TABLE fktable (ftest1 int, ftest2 text);

--Step2: 添加外键约束
ALTER TABLE fktable ADD FOREIGN KEY (ftest1, ftest2) REFERENCES pktable(ptest1, ptest2);

--Step3: 插入数据
INSERT INTO pktable VALUES (1, 'example');
INSERT INTO fktable VALUES (1, 'example'); -- 成功
INSERT INTO fktable VALUES (1, 'not_example'); -- 失败

--Step4: 删除表
DROP TABLE fktable;
DROP TABLE pktable;



