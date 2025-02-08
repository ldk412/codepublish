-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例21: 测试 char 类型的多字节字符比较。预期结果：成功
--Step 1: 使用测试用例17中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例17中的表）

--Step 2: 测试多字节字符的比较操作
SELECT '' AS three, * FROM CHAR_TBL WHERE f1 > '€';
SELECT '' AS three, * FROM CHAR_TBL WHERE f1 < '¥';



