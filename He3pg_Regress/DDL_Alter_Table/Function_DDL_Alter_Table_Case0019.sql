-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例19: 测试外键约束添加（多列，显式列名）。预期结果：成功
--Step1: 创建表
CREATE TABLE pktable (ptest1 int, ptest2 inet, PRIMARY KEY(ptest1, ptest2));
CREATE TABLE fktable (ftest1 int, ftest2 inet);


--Step2: 添加外键约束（显式列名）
ALTER TABLE fktable ADD FOREIGN KEY (ftest1, ftest2) REFERENCES pktable(ptest1, ptest2);

--Step3: 验证外键约束
INSERT INTO pktable VALUES (1, '192.168.1.1');
INSERT INTO fktable VALUES (1, '192.168.1.1'); -- 成功


--Step4: 删除表
DROP TABLE fktable;
DROP TABLE pktable;


