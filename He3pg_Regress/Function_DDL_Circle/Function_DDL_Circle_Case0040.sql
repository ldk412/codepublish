-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例40: 测试 circle 类型的与其他几何类型的操作（线段）。预期结果：失败
--Step 1: 使用测试用例20中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例20中的表）

--Step 2: 查询 circle 与线段的操作
--SELECT '' AS five, c1.f1 AS circle, l.f1 AS line, (c1.f1 <-> l.f1) AS distance
--FROM CIRCLE_TBL c1, (SELECT '[(0,0),(1,1)]'::lseg AS f1) l;


