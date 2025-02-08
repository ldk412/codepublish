-- @testpoint: Regress, Function, DDL_Box
-- @owner: lidiankun

--测试用例23: 测试 box 类型的面积计算（退化情况）。预期结果：成功
--Step 1: 使用测试用例22中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例22中的表）

--Step 2: 查询退化情况的 box 面积
SELECT '' AS four, b.*, area(b.f1) as barea FROM BOX_TBL b;



