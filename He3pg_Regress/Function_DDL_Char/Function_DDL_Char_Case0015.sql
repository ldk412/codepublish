-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例15: 测试 char 类型的索引创建和使用。预期结果：成功
--Step 1: 创建测试表
DROP TABLE IF EXISTS CHAR_TBL;
CREATE TABLE CHAR_TBL(f1 char);

--Step 2: 插入数据
INSERT INTO CHAR_TBL (f1) VALUES ('a');
INSERT INTO CHAR_TBL (f1) VALUES ('A');
INSERT INTO CHAR_TBL (f1) VALUES ('1');
INSERT INTO CHAR_TBL (f1) VALUES ('3');
INSERT INTO CHAR_TBL (f1) VALUES ('');

--Step 3: 创建索引
CREATE INDEX char_idx ON CHAR_TBL(f1);

--Step 4: 查询数据
SELECT '' AS five, * FROM CHAR_TBL WHERE f1 = 'a';
SELECT '' AS five, * FROM CHAR_TBL WHERE f1 > 'A';


