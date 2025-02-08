-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例14: 测试 char 类型的比较操作（固定长度数组）。预期结果：成功
--Step 1: 使用测试用例5中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例5中的表）

--Step 2: 测试比较操作
SELECT '' AS four, c.* FROM CHAR_TBL c WHERE c.f1 = 'abcd';
SELECT '' AS four, c.* FROM CHAR_TBL c WHERE c.f1 <> 'abcd';
SELECT '' AS four, c.* FROM CHAR_TBL c WHERE c.f1 < 'abcd';
SELECT '' AS four, c.* FROM CHAR_TBL c WHERE c.f1 <= 'abcd';
SELECT '' AS four, c.* FROM CHAR_TBL c WHERE c.f1 > 'abcd';
SELECT '' AS four, c.* FROM CHAR_TBL c WHERE c.f1 >= 'abcd';



