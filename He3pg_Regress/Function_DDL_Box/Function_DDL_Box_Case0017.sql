-- @testpoint: Regress, Function, DDL_Box
-- @owner: lidiankun

--测试用例17: 测试 box 类型的完全包含关系。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 测试 box 的完全包含关系
SELECT '' AS one, b1.*, b2.* FROM BOX_TBL b1, BOX_TBL b2 WHERE b1.f1 @> b2.f1 AND NOT b1.f1 ~= b2.f1;


