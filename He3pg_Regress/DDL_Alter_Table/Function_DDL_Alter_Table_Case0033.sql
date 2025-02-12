-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例33: 测试外键约束的添加。预期结果：成功
--Step1: 创建临时表
CREATE TEMP TABLE PKTABLE (ptest1 int PRIMARY KEY);
CREATE TEMP TABLE FKTABLE (ftest1 int);

--Step2: 添加外键约束
ALTER TABLE FKTABLE ADD CONSTRAINT fknd FOREIGN KEY(ftest1) REFERENCES PKTABLE
  ON DELETE CASCADE ON UPDATE NO ACTION NOT DEFERRABLE;

--Step3: 插入数据
INSERT INTO PKTABLE VALUES (1);
INSERT INTO FKTABLE VALUES (1); -- 成功



