-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例30: 测试外键约束添加（多列，验证约束成功）。预期结果：成功
--Step1: 创建表
CREATE TABLE pktable (ptest1 int, ptest2 text, PRIMARY KEY(ptest1, ptest2));
CREATE TABLE fktable (ftest1 int, ftest2 text);

--Step2: 添加外键约束
ALTER TABLE fktable ADD FOREIGN KEY (ftest1, ftest2) REFERENCES pktable(ptest1, ptest2);

--Step3: 插入数据
INSERT INTO pktable VALUES (1, 'example');
INSERT INTO fktable VALUES (1, 'example'); -- 成功

--Step4: 验证外键约束
SELECT * FROM fktable WHERE ftest1 = 1 AND ftest2 = 'example'; -- 应成功

--Step5: 删除表
DROP TABLE fktable;
DROP TABLE pktable;


