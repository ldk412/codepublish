-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例22: 测试 char 类型的多字节字符大小写敏感性。预期结果：成功
--Step 1: 创建测试表
DROP TABLE IF EXISTS CHAR_TBL;
CREATE TABLE CHAR_TBL(f1 char(4));

--Step 2: 插入多字节字符数据
INSERT INTO CHAR_TBL (f1) VALUES ('A');
INSERT INTO CHAR_TBL (f1) VALUES ('a');
INSERT INTO CHAR_TBL (f1) VALUES ('Ä');
INSERT INTO CHAR_TBL (f1) VALUES ('ä');



