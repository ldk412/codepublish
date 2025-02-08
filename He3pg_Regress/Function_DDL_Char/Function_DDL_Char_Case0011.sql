-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例11: 测试 char 类型的大小写敏感性。预期结果：成功
--Step 1: 使用测试用例2中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例2中的表）

--Step 2: 测试大小写敏感性
SELECT '' AS two, c.* FROM CHAR_TBL c WHERE c.f1 = 'A';
SELECT '' AS one, c.* FROM CHAR_TBL c WHERE c.f1 = 'a';



