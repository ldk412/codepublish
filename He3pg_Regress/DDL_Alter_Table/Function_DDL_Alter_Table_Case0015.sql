-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例15: 测试外键约束添加（混合类型，失败案例）。预期结果：失败
--Step1: 创建表
CREATE TABLE pktable (ptest1 int PRIMARY KEY);
CREATE TABLE fktable (ftest1 numeric);

--Step2: 尝试添加外键约束（应失败）
ALTER TABLE fktable ADD FOREIGN KEY (ftest1) REFERENCES pktable;

--Step3: 删除表
DROP TABLE fktable;
DROP TABLE pktable;


