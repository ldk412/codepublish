-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例32: 测试 char 类型的多字节字符与其他类型比较（混合大小写，大小写不敏感）。预期结果：成功
--Step 1: 使用测试用例27中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例27中的表）

--Step 2: 测试多字节字符与其他类型比较（混合大小写，大小写不敏感）
SELECT '' AS four, * FROM CHAR_TBL WHERE lower(f1) = lower(f2);
SELECT '' AS four, * FROM CHAR_TBL WHERE upper(f1) = upper(f2);



