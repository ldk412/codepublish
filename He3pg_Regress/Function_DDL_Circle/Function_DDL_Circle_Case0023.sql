-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例23: 测试 circle 类型的边界情况（非常大的半径）。预期结果：成功
--Step 1: 使用测试用例20中的表
--（无需重复创建表，直接使用测试用例20中的表）

--Step 2: 插入非常大的半径的 circle 数据
INSERT INTO CIRCLE_TBL VALUES ('<(0,0),1e10>');



