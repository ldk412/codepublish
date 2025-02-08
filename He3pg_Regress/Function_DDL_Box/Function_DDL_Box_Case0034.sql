-- @testpoint: Regress, Function, DDL_Box
-- @owner: lidiankun

--测试用例34: 测试 box 类型的面积小于等于操作（退化情况）。预期结果：成功
--Step 1: 使用测试用例22中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例22中的表）

--Step 2: 测试退化情况的 box 面积小于等于操作
SELECT '' AS four, b.f1 FROM BOX_TBL b WHERE b.f1 <= box '(3.0,3.0,5.0,5.0)';



