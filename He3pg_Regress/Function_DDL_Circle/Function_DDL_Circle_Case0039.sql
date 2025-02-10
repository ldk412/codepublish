-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例39: 测试 circle 类型的与其他几何类型的操作（点）。预期结果：成功
--Step 1: 使用测试用例20中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例20中的表）

--Step 2: 查询 circle 与点的操作
SELECT '' AS five, c1.f1 AS circle, p.f1 AS point, (c1.f1 <-> p.f1) AS distance
  FROM CIRCLE_TBL c1, (SELECT '(1,1)'::point AS f1) p;



