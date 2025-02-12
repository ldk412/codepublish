-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例34: 测试外键约束的可延迟性。预期结果：成功
--Step1: 创建外键约束
ALTER TABLE FKTABLE ADD CONSTRAINT fkdd FOREIGN KEY(ftest1) REFERENCES PKTABLE
  ON DELETE CASCADE ON UPDATE NO ACTION DEFERRABLE INITIALLY DEFERRED;

--Step2: 插入数据
INSERT INTO PKTABLE VALUES (2);
INSERT INTO FKTABLE VALUES (2); -- 成功



