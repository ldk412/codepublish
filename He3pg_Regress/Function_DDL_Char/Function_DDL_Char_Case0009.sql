-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例9: 测试 char 类型的边界情况处理。预期结果：成功
--Step 1: 创建测试表
DROP TABLE IF EXISTS CHAR_TBL;
CREATE TABLE CHAR_TBL(f1 char(1));

--Step 2: 插入边界情况的数据
INSERT INTO CHAR_TBL (f1) VALUES ('a');
INSERT INTO CHAR_TBL (f1) VALUES ('');
INSERT INTO CHAR_TBL (f1) VALUES (' ');



