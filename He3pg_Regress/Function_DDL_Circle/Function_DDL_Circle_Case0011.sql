-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例11: 测试 circle 类型的包含关系。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 查询 circle 的包含关系
SELECT '' AS five, c1.f1 AS one, c2.f1 AS two, (c1.f1 @> c2.f1) AS contains
  FROM CIRCLE_TBL c1, CIRCLE_TBL c2
  WHERE c1.f1 @> c2.f1;



