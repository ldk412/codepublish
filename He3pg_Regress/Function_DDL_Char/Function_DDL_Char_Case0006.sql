-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例6: 测试 char 类型的固定长度数组查询操作。预期结果：成功
--Step 1: 使用测试用例5中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例5中的表）

--Step 2: 查询所有数据
SELECT '' AS four, * FROM CHAR_TBL;



