-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例10: 测试 char 类型的排序操作。预期结果：成功
--Step 1: 使用测试用例2中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例2中的表）

--Step 2: 查询并排序数据
SELECT '' AS seven, * FROM CHAR_TBL ORDER BY f1;



