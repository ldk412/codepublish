-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例22: 测试外键约束添加（多列，错误的列数据类型）。预期结果：失败
--Step1: 创建表
CREATE TABLE pktable (ptest1 int, ptest2 text, PRIMARY KEY(ptest1, ptest2));
CREATE TABLE fktable (ftest1 int, ftest2 int); -- 数据类型不匹配

--Step2: 尝试添加外键约束（应失败）
ALTER TABLE fktable ADD FOREIGN KEY (ftest1, ftest2) REFERENCES pktable(ptest1, ptest2);

--Step3: 删除表
DROP TABLE fktable;
DROP TABLE pktable;


