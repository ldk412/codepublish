-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例21: 测试外键约束添加（多列，错误的列顺序）。预期结果：失败
--Step1: 创建表
CREATE TABLE pktable (ptest1 int, ptest2 text, PRIMARY KEY(ptest1, ptest2));
CREATE TABLE fktable (ftest2 text, ftest1 int);

--Step2: 尝试添加外键约束（应失败）
ALTER TABLE fktable ADD FOREIGN KEY (ftest1, ftest2) REFERENCES pktable(ptest2, ptest1);

--Step3: 删除表
DROP TABLE fktable;
DROP TABLE pktable;



