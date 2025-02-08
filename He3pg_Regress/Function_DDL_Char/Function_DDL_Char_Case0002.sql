-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例2: 测试 char 类型的表创建和插入操作。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE CHAR_TBL(f1 char);

--Step 2: 插入不同格式的数据
INSERT INTO CHAR_TBL (f1) VALUES ('a');
INSERT INTO CHAR_TBL (f1) VALUES ('A');
INSERT INTO CHAR_TBL (f1) VALUES ('1');
INSERT INTO CHAR_TBL (f1) VALUES (2);
INSERT INTO CHAR_TBL (f1) VALUES ('3');
INSERT INTO CHAR_TBL (f1) VALUES ('');
INSERT INTO CHAR_TBL (f1) VALUES ('c');
INSERT INTO CHAR_TBL (f1) VALUES ('c     ');



