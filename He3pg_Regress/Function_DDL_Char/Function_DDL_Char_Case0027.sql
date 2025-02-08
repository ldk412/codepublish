-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例27: 测试 char 类型的多字节字符与其他类型比较。预期结果：成功
--Step 1: 创建测试表
DROP TABLE IF EXISTS CHAR_TBL;
CREATE TABLE CHAR_TBL(f1 char(4), f2 text);

--Step 2: 插入多字节字符数据
INSERT INTO CHAR_TBL (f1, f2) VALUES ('€', '€');
INSERT INTO CHAR_TBL (f1, f2) VALUES ('¥', '¥');
INSERT INTO CHAR_TBL (f1, f2) VALUES ('A', 'A');
INSERT INTO CHAR_TBL (f1, f2) VALUES ('a', 'a');



