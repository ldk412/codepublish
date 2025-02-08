-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例17: 测试 char 类型的多字节字符输入。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE CHAR_TBL(f1 char(4));

--Step 2: 插入多字节字符数据
INSERT INTO CHAR_TBL (f1) VALUES ('€');
INSERT INTO CHAR_TBL (f1) VALUES ('¥');
INSERT INTO CHAR_TBL (f1) VALUES ('€   ');



