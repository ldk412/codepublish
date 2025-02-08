-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例38: 测试 char 类型的多字节字符与其他类型比较（混合大小写，大小写不敏感，排序，升序和降序）。预期结果：成功
--Step 1: 使用测试用例27中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例27中的表）

--Step 2: 测试多字节字符与其他类型比较（混合大小写，大小写不敏感，排序，升序和降序）
SELECT '' AS four, * FROM CHAR_TBL ORDER BY lower(f1) ASC, lower(f2) DESC;



