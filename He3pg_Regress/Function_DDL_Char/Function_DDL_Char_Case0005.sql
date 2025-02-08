-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例5: 测试 char 类型的固定长度数组操作。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE CHAR_TBL(f1 char(4));

--Step 2: 插入不同长度的数据
INSERT INTO CHAR_TBL (f1) VALUES ('a');
INSERT INTO CHAR_TBL (f1) VALUES ('ab');
INSERT INTO CHAR_TBL (f1) VALUES ('abcd');
INSERT INTO CHAR_TBL (f1) VALUES ('abcd    ');

--Step 3: 查询所有数据
SELECT '' AS four, * FROM CHAR_TBL;



