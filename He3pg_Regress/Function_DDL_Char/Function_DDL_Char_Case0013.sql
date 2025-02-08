-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例13: 测试 char 类型的截断处理。预期结果：成功
--Step 1: 创建测试表
DROP TABLE IF EXISTS CHAR_TBL;
CREATE TABLE CHAR_TBL(f1 char(3));

--Step 2: 插入超过长度限制的数据
INSERT INTO CHAR_TBL (f1) VALUES ('abc');

--Step 3: 查询数据
SELECT '' AS three, * FROM CHAR_TBL;



