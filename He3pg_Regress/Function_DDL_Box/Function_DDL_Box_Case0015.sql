-- @testpoint: Regress, Function, DDL_Box
-- @owner: lidiankun

--测试用例15: 测试 box 类型的相等操作。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 测试 box 的相等操作
SELECT '' AS one, b.f1 FROM BOX_TBL b WHERE box '(1,1,3,3)' ~= b.f1;


