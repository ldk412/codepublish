-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例38: 测试 circle 类型的最远点操作。预期结果：成功
--Step 1: 使用测试用例20中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例20中的表）

--Step 2: 查询最远点操作
SELECT '' AS five, c1.f1 AS one, c2.f1 AS two, (c1.f1 <-> c2.f1) AS farthest
  FROM CIRCLE_TBL c1, CIRCLE_TBL c2
  ORDER BY (c1.f1 <-> c2.f1) DESC LIMIT 1;



