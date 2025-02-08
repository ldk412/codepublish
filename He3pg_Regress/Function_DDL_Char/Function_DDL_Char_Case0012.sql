-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例12: 测试 char 类型的空值处理。预期结果：成功
--Step 1: 创建测试表
DROP TABLE IF EXISTS CHAR_TBL;
CREATE TABLE CHAR_TBL(f1 char);

--Step 2: 插入包含空值的数据
INSERT INTO CHAR_TBL (f1) VALUES (NULL);
INSERT INTO CHAR_TBL (f1) VALUES ('');

--Step 3: 查询包含空值的数据
SELECT '' AS three, * FROM CHAR_TBL WHERE f1 IS NULL;
SELECT '' AS three, * FROM CHAR_TBL WHERE f1 = '';



