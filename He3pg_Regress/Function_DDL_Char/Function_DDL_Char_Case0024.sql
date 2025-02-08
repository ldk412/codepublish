-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例24: 测试 char 类型的多字节字符排序（大小写敏感）。预期结果：成功
--Step 1: 使用测试用例22中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例22中的表）

--Step 2: 查询并排序多字节字符数据（大小写敏感）
SELECT '' AS four, * FROM CHAR_TBL ORDER BY f1;



