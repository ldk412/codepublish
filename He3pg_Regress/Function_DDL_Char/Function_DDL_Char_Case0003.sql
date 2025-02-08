-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例3: 测试 char 类型的查询操作。预期结果：成功
--Step 1: 使用测试用例2中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例2中的表）

--Step 2: 查询所有数据
SELECT '' AS seven, * FROM CHAR_TBL;

--Step 3: 查询不等于 'a' 的数据
SELECT '' AS six, c.* FROM CHAR_TBL c WHERE c.f1 <> 'a';

--Step 4: 查询等于 'a' 的数据
SELECT '' AS one, c.* FROM CHAR_TBL c WHERE c.f1 = 'a';

--Step 5: 查询小于 'a' 的数据
SELECT '' AS five, c.* FROM CHAR_TBL c WHERE c.f1 < 'a';

--Step 6: 查询小于等于 'a' 的数据
SELECT '' AS six, c.* FROM CHAR_TBL c WHERE c.f1 <= 'a';

--Step 7: 查询大于 'a' 的数据
SELECT '' AS one, c.* FROM CHAR_TBL c WHERE c.f1 > 'a';

--Step 8: 查询大于等于 'a' 的数据
SELECT '' AS two, c.* FROM CHAR_TBL c WHERE c.f1 >= 'a';



