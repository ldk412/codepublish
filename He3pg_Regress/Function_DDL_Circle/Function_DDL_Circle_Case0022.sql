-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例22: 测试 circle 类型的边界情况（零半径）。预期结果：成功
--Step 1: 使用测试用例20中的表
--（无需重复创建表，直接使用测试用例20中的表）

--Step 2: 插入零半径的 circle 数据
INSERT INTO CIRCLE_TBL VALUES ('<(0,0),0>');



