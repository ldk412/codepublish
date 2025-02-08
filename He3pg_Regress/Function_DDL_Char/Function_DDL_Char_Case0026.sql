-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例26: 测试 char 类型的多字节字符比较（大小写敏感）。预期结果：成功
--Step 1: 使用测试用例22中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例22中的表）

--Step 2: 测试多字节字符的大小写比较操作
SELECT '' AS four, * FROM CHAR_TBL WHERE f1 > 'A';
SELECT '' AS four, * FROM CHAR_TBL WHERE f1 < 'a';
SELECT '' AS four, * FROM CHAR_TBL WHERE f1 > 'Ä';
SELECT '' AS four, * FROM CHAR_TBL WHERE f1 < 'ä';



