-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例7: 测试 circle 类型的半径过滤。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 查询半径小于 5 的 circle
SELECT '' AS two, f1 FROM CIRCLE_TBL WHERE radius(f1) < 5;



